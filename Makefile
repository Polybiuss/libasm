LIB = libasm.a
PROG = libprog
OBJ_DIR = obj
RW_DIR = rw

RFILE = $(RW_DIR)/read.text	\
	$(RW_DIR)/ft_read.text	\

WFILE = $(RW_DIR)/write.text	\
	$(RW_DIR)/ft_write.text	\

RWFILE = $(RFILE)	\
	$(WFILE)	\

SRC = ft_strlen.s	\
	ft_strcmp.s	\
	ft_strcpy.s	\
	ft_write.s	\
	ft_read.s	\
	ft_strdup.s	\

SRCC = main.c	\

NASM = nasm
NFLAGS = -felf64

LD = ld

AR = ar

CC = cc
CFLAGS = -Wall -Wextra -Werror

GREEN = \033[0;32m
CYAN = \033[0;36m
RESET = \033[0m
GRAY = \033[90m

SUCCESS = $(GREEN)[SUCCESS]$(RESET)
INFO = $(CYAN)[INFO]$(RESET)

OBJ = $(SRC:%.s=$(OBJ_DIR)/%.o)

all: $(LIB)

test: all $(PROG) 

$(LIB): $(OBJ)
	@echo "$(INFO) Creating $(LIB)...$(GRAY)"
	@$(AR) -rcs $@ $^
	@echo "$(SUCCESS) $(LIB) created succesfully!"

$(OBJ_DIR)/%.o: %.s | $(OBJ_DIR)
	@echo "$(INFO) Compiling $<...$(GRAY)"
	@mkdir -p $(dir $@)
	$(NASM) $(NFLAGS) $< -o $@

$(OBJ_DIR):
	@if [ ! -d ./$(OBJ_DIR) ]; then \
		echo "$(INFO) Creating $(OBJ_DIR) directory..."; \
		echo "$(GRAY)mkdir -p $(OBJ_DIR)"; \
		mkdir -p $(OBJ_DIR); \
	fi

$(PROG): $(RWFILE)
	@echo "$(INFO) Creating $(PROG)...$(GRAY)"
	@$(CC) $(CFLAGS) $(SRCC) $(LIB) -o $(PROG)
	@echo "$(SUCCESS) $(PROG) created succesfully!"

$(RWFILE) : $(RW_DIR)

$(RW_DIR):
	@if [ ! -d ./$(RW_DIR) ]; then \
		echo "$(INFO) Creating $(RW_DIR) directory..."; \
		echo "$(GRAY)mkdir -p $(RW_DIR)"; \
		mkdir -p $(RW_DIR); \
	fi

$(RFILE):
	@echo "$(INFO) Creating $@...$(GRAY)"
	@echo "truncate -s 0 $@$(RESET)"
	@touch $@
	@echo "$(INFO)echo "hello world" > $@$(RESET)"
	@echo "hello world" > $@
	@echo "$(SUCCESS) Created $@ succesfully$(RESET)"

$(WFILE):
	@echo "$(INFO) Creating $@...$(GRAY)"
	@echo "truncate -s 0 $@$(RESET)"
	@touch $@
	@echo "$(SUCCESS) Created $@ succesfully$(RESET)"

clean:
	@echo "$(INFO) Removing object files..$(GRAY)"
	@rm -rf $(OBJ_DIR)
	@rm -rf $(RW_DIR)
	@echo "$(SUCCESS) Objects removed!"

fclean : clean
	@echo "$(INFO) Removing $(NAME)...$(GRAY)"
	@rm -rf $(LIB) $(PROG)
	@echo "$(SUCCESS) $(LIB) removed!"

re : fclean all

.PHONY: all clean fclean re test dir