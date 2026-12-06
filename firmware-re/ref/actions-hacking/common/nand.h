#ifndef ATJ_NAND_H
#define ATJ_NAND_H

#include "common.h"
#include <stdbool.h>

typedef struct {
    uint32_t clock_freq;
    uint32_t bus_width;
    uint32_t dma_channel;
} nand_controller_config_t;

typedef struct {
    uint32_t page_size;
    uint32_t pages_per_block;
    uint32_t blocks_count;
    uint32_t oob_size;
    uint32_t sector_size;
} nand_chip_config_t;


#if SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ225x
typedef enum  {
    /* TODO */
    NAND_RF_DEFAULT
} nand_read_flags_t;

typedef enum  {
    /* TODO */
    NAND_WF_DEFAULT
} nand_write_flags_t;

#elif SOC_FAMILY(SOC_VERSION) == SOC_FAMILY_ATJ227x

typedef enum  {
    NAND_RF_DESCRAMBLE = 1 << 0,
    /* ECC data in OOB area */
    NAND_RF_NOECC      = 0 << 1, /* do not do HW ECC */
    NAND_RF_BCH12      = 1 << 1, /* actually can recover up to  5 bits */
    NAND_RF_BCH24      = 2 << 1, /* actually can recover up to 19 bits */
    NAND_RF_BCH40      = 3 << 1, /* actually can recover up to 27 bits */
    NAND_RF_BCH60      = 4 << 1, /* actually can recover up to 35 bits */
    /* user data size in OOB area (prepends BCH data) */
    NAND_RF_NOUDAT     = 0 << 4, /* no user data wanted in oob */
    NAND_RF_UDAT2      = 1 << 4, /* 2 bytes of user data in oob */
    NAND_RF_UDAT4      = 2 << 4, /* 4 bytes of user data in oob */
    NAND_RF_UDAT6      = 3 << 4, /* 6 bytes of user data in oob */
    NAND_RF_UDAT8      = 4 << 4, /* 8 bytes of user data in oob */

    NAND_RF_SKIP_READ  = 1 << 7, /* used for read contents of data register after partial write */
    /* These setting are used for almost whole chip */
    NAND_RF_DEFAULT    = NAND_RF_DESCRAMBLE | NAND_RF_BCH40 | NAND_RF_UDAT8,
    /* These setting are used for first sectors (loader) */
    NAND_RF_LOADER     = NAND_RF_DESCRAMBLE | NAND_RF_BCH24 | NAND_RF_UDAT4,
    /* These settings are useful for getting raw NAND content */
    NAND_RF_RAW        = NAND_RF_NOECC | NAND_RF_NOUDAT,
} nand_read_flags_t;

typedef enum  {
    NAND_WF_SCRAMBLE   = NAND_RF_DESCRAMBLE,
    NAND_WF_NOECC      = NAND_RF_NOECC,
    NAND_WF_BCH12      = NAND_RF_BCH12,
    NAND_WF_BCH24      = NAND_RF_BCH24,
    NAND_WF_BCH40      = NAND_RF_BCH40,
    NAND_WF_BCH60      = NAND_RF_BCH60,
    NAND_WF_NOUDAT     = NAND_RF_NOUDAT,
    NAND_WF_UDAT2      = NAND_RF_UDAT2,
    NAND_WF_UDAT4      = NAND_RF_UDAT4,
    NAND_WF_UDAT6      = NAND_RF_UDAT6,
    NAND_WF_UDAT8      = NAND_RF_UDAT8,

    NAND_WF_DEFAULT    = NAND_WF_SCRAMBLE | NAND_WF_BCH40 | NAND_WF_UDAT8,
    NAND_WF_LOADER     = NAND_WF_SCRAMBLE | NAND_WF_BCH24 | NAND_WF_UDAT4,
    NAND_WF_RAW        = NAND_WF_NOECC | NAND_WF_NOUDAT,
} nand_write_flags_t;

extern const nand_controller_config_t nand_default_config;
extern const nand_chip_config_t mt29f64g08c_config;

#endif

/**
 * @brief initializes NAND controller
 * @retval 0 when success
 */
int NAND_controller_init(const nand_controller_config_t *cfg);

/**
 * @brief resets NAND chip by issuing 0xff command
 * @retval 0 when success
 */
int NAND_chip_reset(void);

/**
 * @brief reads Chip ID
 * @details typically 5-6 bytes of vendor specific data
 * but you have yo provide 8 bytes array
 * @retval 0 when success
 */
int NAND_chip_read_id(uint8_t *out_id);


/**
 * @brief reads Chip parameters page
 * @details typically 256 bytes of vendor specific data
 * @retval 0 when success
 */
int NAND_chip_read_params_page(uint8_t *out_params);

/**
 * @brief retrieves Chip status by sending 0x70 command
 * @return negative on error, positive and zero - the status
 */
int NAND_chip_get_status(void);

/**
 * @brief configures internal data for specific chip layout
 * @details subsequent operations such as read/erase/program
 * @retval 0 when success
 */
int NAND_chip_configure(const nand_chip_config_t *cfg);

/**
 * @brief reads one sector with data into RAM
 * @details @ref NAND_chip_configure must be done first
 * @retval 0 when success
 */
int NAND_chip_read_sector(uint32_t block, uint32_t page, uint32_t offset,
                          uint8_t *out_sector, nand_read_flags_t flags);

/**
 * @brief reads oob data into RAM
 * @details @ref NAND_chip_configure must be done first
 * @param[in] bufsz shall be same or larger than configured OOB size
 * @param[in] skip_read similar to @ref NAND_RF_SKIP_READ flag for read op.
 * It allows read NAND chip data register unmodified by read command.
 * It is useful for peeking write contents to make sure that data in it is
 * in intended state.
 * @retval 0 when success
 */
int NAND_chip_read_oob(uint32_t block, uint32_t page, uint8_t *buffer,
                       uint32_t bufsz, bool skip_read);

/**
 * @brief erases one block on the chip
 * @details @ref NAND_chip_configure must be done first
 * @retval 0 when success
 */
int NAND_chip_erase_block(uint32_t block);

/**
 * @brief opens a page to write
 * @details @ref NAND_chip_configure must be done first
 * @details fill the page cache with @ref NAND_chip_write_sector first
 * @retval 0 when success
 */
int NAND_chip_program_page_start(uint32_t block, uint32_t page);

/**
 * @brief writes one sector to the chip page cache
 * @details @ref NAND_chip_program_page_start must be called first
 * @retval 0 when success
 */
int NAND_chip_write_sector(uint32_t offset, const uint8_t *data,
                           nand_write_flags_t flags);

/**
 * @brief finally writes the page to the chip
 * @details the page to write to defined in @ref NAND_chip_program_page_start call
 * @details fill the page cache with @ref NAND_chip_write_sector first
 * @retval 0 when success
 */
int NAND_chip_program_page_finish(void);

/**
 * @brief gets user data, readed as part of
 * @details @ref NAND_chip_read_sector call
 * @details fills 8 bytes in provided @p out_data memory
 */
void NAND_chip_get_user_data(uint8_t *out_data);

/**
 * @brief sets user data to write as part of
 * @details @ref NAND_chip_write_sector call
 * @param[in] data array of user data
 * @param[in] size 0,2,4,6,8 are valid sizes for ATJ2273
 * @retval 0 when success
 */
int NAND_chip_set_user_data(const uint8_t *data, uint32_t size);

#endif // ATJ_NAND_H
