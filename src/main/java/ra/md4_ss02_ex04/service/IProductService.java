package ra.md4_ss02_ex04.service;

import ra.md4_ss02_ex04.entity.Product;

import java.util.List;

public interface IProductService {
    List<Product> getAllProducts();
void addProduct(Product product);
}
