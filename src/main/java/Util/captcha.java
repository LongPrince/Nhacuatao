package Util;

import java.awt.image.BufferedImage;
import java.io.IOException;
import java.util.Properties;

import javax.imageio.ImageIO;
import javax.servlet.Servlet;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.google.code.kaptcha.Producer;
import com.google.code.kaptcha.util.Config;

/**
 * Servlet implementation class Captcha
 */
@WebServlet("/Captcha")
public class captcha extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public captcha() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see Servlet#init(ServletConfig)
	 */
	private Producer kaptchaProducer;

	public void init() throws ServletException {
		super.init();

		Properties props = new Properties();
		props.put("kaptcha.textproducer.font.color", "blue");
		props.put("kaptcha.textproducer.char.space", "5");
		props.put("kaptcha.textproducer.char.length", "5");

		Config config = new Config(props);
		kaptchaProducer = config.getProducerImpl();

	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session = request.getSession();

		// Tạo chuỗi captcha
		String capText = kaptchaProducer.createText();

		// Lưu captcha vào session
		session.setAttribute("captcha_key", capText);

		// Tạo hình ảnh
		BufferedImage bi = kaptchaProducer.createImage(capText);

		// Thiết lập header
		response.setContentType("image/jpeg");

		ImageIO.write(bi, "jpg", response.getOutputStream());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
