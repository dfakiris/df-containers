CC = gcc
FLAGS = -O3 -DNDEBUG -Wall -Wextra -Wpedantic
MAKE_LIB = -fPIC -shared

.PHONY: df_vector df_sparse_matrix install-vector install-matrix

df_vector:
	$(CC) $(FLAGS) $(MAKE_LIB) ./df_vector.c -o libdf_vector.so


df_sparse_matrix:
	$(CC) $(FLAGS) $(MAKE_LIB) ./df_sparse_matrix.c -o libdf_sparse_matrix.so

install-vector:
	sudo cp libdf_vector.so /usr/local/lib
	sudo cp df_vector.h /usr/local/include
	sudo ldconfig

install-matrix:
	sudo cp libdf_sparse_matrix.so /usr/local/lib
	sudo cp df_sparse_matrix.h /usr/local/include
	sudo ldconfig
