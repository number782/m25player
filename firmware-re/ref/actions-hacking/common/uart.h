#ifndef ATJ_UART_H
#define ATJ_UART_H

#include "common.h"

/**
 * @brief Sets up UART for typical usage
 */
void UART1_setup(int baudrate);

/**
 * @brief puts character into UART's FIFO, don't wait for completion
 */
void UART1_putc(char ch);

/**
 * @brief puts C-string into UART's FIFO, don't wait for completion
 */
void UART1_puts(const char* str);

/**
 * @brief transforms 32-bit unsigned value to hex
 * @details and puts to UART's FIFO
 */
void UART1_put_hex32(uint32_t val);

/**
 * @brief transforms 8-bit unsigned value to hex
 * @details and puts to UART's FIFO
 */
void UART1_put_hex8(uint8_t val);

/**
 * @brief transforms 32-bit unsigned value to decimal
 * @details and puts to UART's FIFO
 */
void UART1_put_dec(uint32_t i);

#endif // ATJ_UART_H
