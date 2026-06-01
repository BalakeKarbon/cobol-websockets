SRC_DIR := ../src
BUILD_DIR := ./build
COB_EXPORT_FLAGS = -K cobdom_add_event_listener -K cobdom_append_child -K cobdom_class_style -K cobdom_clear_interval -K cobdom_clear_timeout -K cobdom_create_element -K cobdom_eval -K cobdom_fetch -K cobdom_font_face -K cobdom_get_cookie -K cobdom_href -K cobdom_inner_html -K cobdom_remove_child -K cobdom_remove_event_listener -K cobdom_scroll_into_view -K cobdom_set_class -K cobdom_set_cookie -K cobdom_set_interval -K cobdom_set_timeout -K cobdom_src -K cobdom_string -K cobdom_style -K cobdom_test_string -K cobdom_open_tab -K cobdom_websocket_connect -K cobdom_websocket_send -K cobdom_websocket_close -K cobdom_get_value -K cobdom_append_html

all: $(BUILD_DIR)/web/main.js

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)/web

$(BUILD_DIR)/main.c: | $(BUILD_DIR)
	cobc -C -o $@ ./ws-demo.cob $(COB_EXPORT_FLAGS) -K MAIN -K ONOPENWS -K ONMSGWS -K ONERRWS -K SENDMSG

$(BUILD_DIR)/web/main.js: $(BUILD_DIR)/main.c
	/root/sources/emsdk/upstream/emscripten/emcc -o $@ $< -L../build/lib -lcobdom -lgmp -lcob -s EXPORTED_FUNCTIONS=_malloc,_free,_cob_init,_MAIN,_ONOPENWS,_ONMSGWS,_ONERRWS,_SENDMSG -s EXPORTED_RUNTIME_METHODS=ccall,cwrap,HEAP8 -Wno-deprecated-non-prototype

clean:
	rm -rf $(BUILD_DIR)

.PHONY: all clean
