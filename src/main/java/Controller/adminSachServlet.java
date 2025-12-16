package Controller;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUploadException;
import org.apache.commons.fileupload.disk.DiskFileItemFactory;
import org.apache.commons.fileupload.servlet.ServletFileUpload;

import Model.loai;
import Model.loaibo;
import Model.sach;
import Model.sachbo;

@WebServlet("/adminSachServlet")
public class adminSachServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Đường dẫn lưu ảnh
    private static final String UPLOAD_DIRECTORY = "image_sach";
    
    public adminSachServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            request.setCharacterEncoding("utf-8");
            response.setCharacterEncoding("utf-8");
            
            // Kiểm tra đăng nhập admin
            HttpSession session = request.getSession(false);
            Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
            
            if (adminLoggedIn == null || !adminLoggedIn) {
                response.sendRedirect("admindangnhapServlet");
                return;
            }
            
            // Lấy thông tin admin
            String adminUsername = (String) session.getAttribute("adminUsername");
            String adminHoten = (String) session.getAttribute("adminHoten");
            request.setAttribute("adminUsername", adminUsername);
            request.setAttribute("adminHoten", adminHoten);
            request.setAttribute("adminLoggedIn", true);
            
            sachbo sbo = new sachbo();
            loaibo lbo = new loaibo();
            
            String action = request.getParameter("action");
            
            // XỬ LÝ CÁC ACTION
            if ("xoa".equals(action)) {
                String masach = request.getParameter("masach");
                
                // Lấy thông tin sách để xóa ảnh
                sach s = sbo.getSachByMa(masach);
                if (s != null && s.getAnh() != null && !s.getAnh().isEmpty()) {
                    // Lấy đường dẫn thực tế của webapp
                    String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
                    
                    // Lấy tên file từ đường dẫn lưu trong DB (VD: image_sach/123456.jpg)
                    String fileName = new File(s.getAnh()).getName();
                    File fileToDelete = new File(uploadPath + File.separator + fileName);
                    
                    if (fileToDelete.exists()) {
                        fileToDelete.delete();
                        System.out.println("Đã xóa file: " + fileToDelete.getAbsolutePath());
                    }
                }
                
                sbo.xoaSach(masach);
                session.setAttribute("message", "Đã xóa sách thành công!");
                response.sendRedirect("adminSachServlet");
                return;
                
            } else if ("sua".equals(action)) {
                String masach = request.getParameter("masach");
                sach s = sbo.getSachByMa(masach);
                request.setAttribute("sachEdit", s);
            }
            
            // Lấy tham số tìm kiếm và filter
            String keyword = request.getParameter("keyword");
            String maloai = request.getParameter("maloai");
            
            // Lấy danh sách sách
            ArrayList<sach> dsSach;
            if ((keyword != null && !keyword.trim().isEmpty()) || 
                (maloai != null && !maloai.trim().isEmpty())) {
                dsSach = sbo.timKiemSach(keyword, maloai);
            } else {
                dsSach = sbo.getSach();
            }
            
            // Lấy danh sách loại
            ArrayList<loai> dsLoai = lbo.getLoai();
            
            request.setAttribute("dsSach", dsSach);
            request.setAttribute("dsLoai", dsLoai);
            request.setAttribute("selectedLoai", maloai);
            request.setAttribute("searchKeyword", keyword);
            
            request.getRequestDispatcher("adminsach.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error_message", "Đã xảy ra lỗi: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("utf-8");
        response.setCharacterEncoding("utf-8");
        
        // Kiểm tra đăng nhập admin
        HttpSession session = request.getSession(false);
        Boolean adminLoggedIn = (Boolean) session.getAttribute("adminLoggedIn");
        
        if (adminLoggedIn == null || !adminLoggedIn) {
            response.sendRedirect("admindangnhapServlet");
            return;
        }
        
        // Kiểm tra xem có phải multipart request không
        if (!ServletFileUpload.isMultipartContent(request)) {
            response.sendRedirect("adminSachServlet");
            return;
        }
        
        try {
            sachbo sbo = new sachbo();
            
            // Cấu hình upload file
            DiskFileItemFactory factory = new DiskFileItemFactory();
            ServletFileUpload upload = new ServletFileUpload(factory);
            
            // Đường dẫn lưu file - Lấy đường dẫn thực tế của webapp
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIRECTORY;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }
            
            System.out.println("Upload path: " + uploadPath);
            
            // Parse request
            List<FileItem> fileItems = upload.parseRequest(request);
            
            String masach = null;
            String tensach = null;
            String tacgia = null;
            long soluong = 0;
            long gia = 0;
            String maloai = null;
            String action = null;
            String oldImage = null;
            String imageFileName = null;
            
            // Đọc các field và file
            for (FileItem fileItem : fileItems) {
                if (fileItem.isFormField()) {
                    // Xử lý các trường form thông thường
                    String fieldName = fileItem.getFieldName();
                    String fieldValue = fileItem.getString("UTF-8");
                    
                    switch (fieldName) {
                        case "masach":
                            masach = fieldValue;
                            break;
                        case "tensach":
                            tensach = fieldValue;
                            break;
                        case "tacgia":
                            tacgia = fieldValue;
                            break;
                        case "soluong":
                            if (fieldValue != null && !fieldValue.isEmpty()) {
                                soluong = Long.parseLong(fieldValue);
                            }
                            break;
                        case "gia":
                            if (fieldValue != null && !fieldValue.isEmpty()) {
                                gia = Long.parseLong(fieldValue);
                            }
                            break;
                        case "maloai":
                            maloai = fieldValue;
                            break;
                        case "action":
                            action = fieldValue;
                            break;
                        case "oldImage":
                            oldImage = fieldValue;
                            break;
                    }
                } else {
                    // Xử lý file upload
                    String fileName = fileItem.getName();
                    if (fileName != null && !fileName.isEmpty()) {
                        // Lấy tên file (không có đường dẫn)
                        fileName = new File(fileName).getName();
                        
                        // Tạo tên file unique với timestamp
                        String fileExtension = "";
                        int lastDot = fileName.lastIndexOf('.');
                        if (lastDot > 0) {
                            fileExtension = fileName.substring(lastDot);
                        }
                        
                        imageFileName = System.currentTimeMillis() + fileExtension;
                        
                        // Đường dẫn đầy đủ để lưu file
                        String fileImg = uploadPath + File.separator + imageFileName;
                        File file = new File(fileImg);
                        
                        try {
                            fileItem.write(file);
                            System.out.println("UPLOAD THÀNH CÔNG!");
                            System.out.println("Đường dẫn lưu file: " + fileImg);
                        } catch (Exception e) {
                            e.printStackTrace();
                            System.out.println("Lỗi khi lưu file: " + e.getMessage());
                        }
                    }
                }
            }
            
            // Xử lý action
            if ("them".equals(action)) {
                // Kiểm tra mã sách đã tồn tại chưa
                if (sbo.kiemTraMaSachTonTai(masach)) {
                    session.setAttribute("message", "Lỗi: Mã sách đã tồn tại!");
                    response.sendRedirect("adminSachServlet");
                    return;
                }
                
                // Đường dẫn ảnh để lưu vào DB (dạng relative path)
                String imagePath = imageFileName != null ? UPLOAD_DIRECTORY + "/" + imageFileName : "";
                
                sach s = new sach(masach, tensach, tacgia, soluong, gia, imagePath, maloai);
                int kq = sbo.themSach(s);
                
                if (kq > 0) {
                    session.setAttribute("message", "Thêm sách thành công!");
                } else {
                    session.setAttribute("message", "Lỗi khi thêm sách!");
                }
                
            } else if ("sua".equals(action)) {
                String imagePath;
                
                if (imageFileName != null) {
                    // Có upload ảnh mới
                    imagePath = UPLOAD_DIRECTORY + "/" + imageFileName;
                    
                    // Xóa ảnh cũ
                    if (oldImage != null && !oldImage.isEmpty()) {
                        String oldFileName = new File(oldImage).getName();
                        File oldFile = new File(uploadPath + File.separator + oldFileName);
                        if (oldFile.exists()) {
                            oldFile.delete();
                            System.out.println("Đã xóa ảnh cũ: " + oldFile.getAbsolutePath());
                        }
                    }
                } else {
                    // Giữ ảnh cũ
                    imagePath = oldImage;
                }
                
                sach s = new sach(masach, tensach, tacgia, soluong, gia, imagePath, maloai);
                int kq = sbo.suaSach(s);
                
                if (kq > 0) {
                    session.setAttribute("message", "Cập nhật sách thành công!");
                } else {
                    session.setAttribute("message", "Lỗi khi cập nhật sách!");
                }
            }
            
            response.sendRedirect("adminSachServlet");
            
        } catch (FileUploadException e) {
            e.printStackTrace();
            session.setAttribute("message", "Lỗi upload file: " + e.getMessage());
            response.sendRedirect("adminSachServlet");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("message", "Lỗi: " + e.getMessage());
            response.sendRedirect("adminSachServlet");
        }
    }
}