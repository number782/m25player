#ifndef ATJ_MMC_H
#define ATJ_MMC_H

#include "common.h"
#include <stdbool.h>

typedef union {
    uint32_t raw[4];
    struct __attribute__((packed)) {
        unsigned :1; // not used always 1
        unsigned crc:7;
        unsigned mdt:12;
        unsigned :4; // reserved
        unsigned psn:32;
        unsigned prv:8;
        unsigned long long pnm:40;
        unsigned oid:16;
        unsigned mid:8;
    } cid;

    struct __attribute__((packed)) {
        unsigned :1; // not used always 1
        unsigned crc:7;
        unsigned :2; // reserved
        unsigned file_format:2;
        unsigned tmp_write_protect:1;
        unsigned perm_write_protect:1;
        unsigned copy:1;
        unsigned file_format_grp:1;
        unsigned :5; // reserved
        unsigned write_bl_partial:1;
        unsigned write_bl_len:4;
        unsigned r2w_factor:3;
        unsigned :2; // reserved
        unsigned wp_grp_enable:1;
        unsigned wp_grp_size:7;
        unsigned sector_size:7;
        unsigned erase_blk_en:1;
        unsigned :1; // reserved
        unsigned c_size:22;
        unsigned :6; // reserved
        unsigned dsr_imp:1;
        unsigned read_blk_misalign:1;
        unsigned write_blk_misalign:1;
        unsigned read_bl_partial:1;
        unsigned read_bl_len:4;
        unsigned ccc:12;
        unsigned tran_speed:8;
        unsigned nsac:8;
        unsigned taac:8;
        unsigned :6; // reserved
        unsigned csd_structure:2;
    } csd_v2;

    struct __attribute__((packed)) {
        unsigned :1; // not used always 1
        unsigned crc:7;
        unsigned :2; // reserved
        unsigned file_format:2;
        unsigned tmp_write_protect:1;
        unsigned perm_write_protect:1;
        unsigned copy:1;
        unsigned file_format_grp:1;
        unsigned :5; // reserved
        unsigned write_bl_partial:1;
        unsigned write_bl_len:4;
        unsigned r2w_factor:3;
        unsigned :2; // reserved
        unsigned wp_grp_enable:1;
        unsigned wp_grp_size:7;
        unsigned sector_size:7;
        unsigned erase_blk_en:1;
        unsigned c_size_mult:3;
        unsigned vdd_w_curr_max:3;
        unsigned vdd_w_curr_min:3;
        unsigned vdd_r_curr_max:3;
        unsigned vdd_r_curr_min:3;
        unsigned c_size:12;
        unsigned :2; // reserved
        unsigned dsr_imp:1;
        unsigned read_blk_misalign:1;
        unsigned write_blk_misalign:1;
        unsigned read_bl_partial:1;
        unsigned read_bl_len:4;
        unsigned ccc:12;
        unsigned tran_speed:8;
        unsigned nsac:8;
        unsigned taac:8;
        unsigned :6; // reserved
        unsigned csd_structure:2;
    } csd_v1;
} cid_csd_reg_t;

typedef union {
    uint64_t raw_be64;
    struct __attribute__((packed)) {
        unsigned vendor_reserved:32;
        unsigned cmd_support:4;
        unsigned :2; // reserved
        unsigned sd_specx:4;
        unsigned sd_spec4:1;
        unsigned ex_security:4;
        unsigned sd_spec3:1;
        unsigned sd_bus_widths:4;
        unsigned sd_security:3;
        unsigned data_stat_after_erase:1; // vendor dependent
        unsigned sd_spec:4;
        unsigned scr_structure:4;
    };
} scr_reg_t;

typedef void *sdmmc_host_t;

typedef struct sdmmc_card {
    sdmmc_host_t host;
    bool is_detected;
    bool is_sd;
    bool is_mmc;
    bool is_sdhc;
    enum {
        CARD_STATE_UNKNOWN,
        CARD_STATE_INACTIVE,
        CARD_STATE_IDLE,
        CARD_STATE_READY,
        CARD_STATE_IDENTIFICATION,
        CARD_STATE_STANDBY,
        CARD_STATE_TRANSFER,
        CARD_STATE_SENDING,
        CARD_STATE_RECEIVING,
    }state;
    uint16_t rca;
    cid_csd_reg_t cid;
    cid_csd_reg_t csd;
    scr_reg_t scr;
    bool scr_valid;
    uint8_t current_bus_width;
} sdmmc_card_t;

/**
 * @brief returns instance of sd/mmc host
 * @details for use with other API methods
 * @retval NULL no such host
 */
sdmmc_host_t sdmmc_get_host_instance(int index);

/**
 * @brief resets host state to default
 */
int sdmmc_host_init(sdmmc_host_t host, uint32_t max_freq, uint8_t max_bus_width);

/**
 * @brief returns card structure associated to host
 * @warning assuming that only one card can be at one host
 *
 */
sdmmc_card_t *sdmmc_get_card_for_host(sdmmc_host_t host);

/**
 * @brief resets the card
 * @retval 0 on success
 */
int sdmmc_card_reset(sdmmc_card_t *card);

/**
 * @brief tries to identify the card
 * @retval 0 on success
 */
int sdmmc_card_identify(sdmmc_card_t *card);

/**
 * @brief tries to select the card
 * @retval 0 on success
 */
int sdmmc_card_select(sdmmc_card_t *card);

/**
 * @brief deselects a card on host
 */
void sdmmc_card_deselect(sdmmc_host_t host);

/**
 * @brief reads one sector from user storage
 * @details one sector is 512 bytes
 * @retval 0 on success
 */
int sdmmc_card_read_single_page(sdmmc_card_t *card, uint32_t offset_sectors, uint8_t *out_data);

/**
 * @brief reads one sector from user storage
 * @details one sector is 512 bytes
 * @retval 0 on success
 */
int sdmmc_card_write_single_page(sdmmc_card_t *card, uint32_t offset_sectors, const uint8_t *data);

/**
 * @brief reads multiple sectors from user storage
 * @details one sector is 512 bytes
 * @retval 0 on success
 */
int sdmmc_card_read_multiple_pages(sdmmc_card_t *card, uint32_t offset_sectors, uint32_t n_pages, uint8_t *out_data);

/**
 * @brief writes multiple sectors to user storage
 * @details one sector is 512 bytes
 * @retval 0 on success
 */
int sdmmc_card_write_multiple_pages(sdmmc_card_t *card, uint32_t offset_sectors, uint32_t n_pages, const uint8_t *data);


#endif // ATJ_MMC_H
