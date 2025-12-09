##
## my-pandoc
## File description:
## Makefile
##

NAME		:=	my-pandoc
NAME_WEB	:=	my-pandoc-web
BUILD_DIR	:=	$(shell stack path --local-install-root)

.PHONY: all build build-cli build-web clean fclean re test install run-web

all: build

build: build-cli build-web

build-cli:
	@echo "Building CLI..."
	@stack build my-pandoc:my-pandoc-exe
	@ln -sf $(BUILD_DIR)/bin/my-pandoc-exe $(NAME)

build-web:
	@echo "Building Web Server..."
	@stack build my-pandoc:my-pandoc-web
	@ln -sf $(BUILD_DIR)/bin/my-pandoc-web $(NAME_WEB)

run-web: build-web
	@echo "Starting web server..."
	@./$(NAME_WEB)

test:
	@stack test

install:
	@stack install

clean:
	@stack clean

fclean:	clean
	@rm -f $(NAME) $(NAME_WEB)

re:		fclean all
