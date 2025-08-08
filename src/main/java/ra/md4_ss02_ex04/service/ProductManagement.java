package ra.md4_ss02_ex04.service;

import ra.md4_ss02_ex04.entity.Product;

import java.util.ArrayList;
import java.util.List;

public class ProductManagement implements IProductService {
    static List<Product> products = new ArrayList<Product>();

    static {
        products.add(new Product(1, "Gạo lứt", 2000, "Mô tả Gạo lứt", "https://cdn.nhathuoclongchau.com.vn/unsafe/800x0/filters:quality(95)/https://cms-prod.s3-sgn09.fptcloud.com/gao_lut_tim_than_co_tac_dung_gi_voi_suc_khoe_1_8a00c95de3.jpg"));
        products.add(new Product(2, "Lạc rang", 2000, "Mô tả Lạc rang", "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQH0fo6dXOP-OWFH0eMJGT1vRtCOCMWsoc6-Q&s"));
        products.add(new Product(3, "Muối vừng", 2000, "Mô tả Muối vừng", "https://i.ytimg.com/vi/qlV3A9cJe9I/maxresdefault.jpg"));
    }

    @Override
    public List<Product> getAllProducts() {
        return products;
    }

    @Override
    public void addProduct(Product product) {
        products.add(product);
    }
}
