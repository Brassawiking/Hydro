#define LOG_COLOR_RESET "\033[0m"
#define LOG_COLOR_RED "\033[31m"
#define LOG_COLOR_GREEN "\033[32m"
#define LOG_COLOR_YELLOW "\033[33m"
#define LOG_COLOR_BLUE "\033[34m"
#define LOG_COLOR_MAGENTA "\033[35m"
#define LOG_COLOR_CYAN "\033[36m"
#define LOG_COLOR_WHITE "\033[37m"

#define Log_info(fmt, ...) printf("%s%s()%s " fmt "\n", LOG_COLOR_BLUE, __func__, LOG_COLOR_RESET, ##__VA_ARGS__)
#define Log_error(fmt, ...) printf("%s%s()%s " fmt "\n", LOG_COLOR_RED, __func__, LOG_COLOR_RESET, ##__VA_ARGS__)