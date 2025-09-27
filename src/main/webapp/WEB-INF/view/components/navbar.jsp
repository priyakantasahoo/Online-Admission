<%@page import="com.onlineadmission.utility.DBContants.ApprovalStatus"%>
<%@ page import="com.onlineadmission.model.*"%>
<%@ page import="com.onlineadmission.dao.*"%>
<%@ page import="com.onlineadmission.utility.*"%>
<%@ page import="org.springframework.context.ApplicationContext"%>
<%@ page
	import="org.springframework.web.context.support.WebApplicationContextUtils"%>
<%@ page import="java.sql.*"%>
<%@ page import="java.util.*"%>


<%
String userType = (String) session.getAttribute("user-login");
Admin admin = null;
Student student = null;
College college = null;
if (userType != null && userType.equals("admin")) {
	admin = (Admin) session.getAttribute("active-user");
}

else if (userType != null && userType.equals("student")) {
	student = (Student) session.getAttribute("active-user");
}

else if (userType != null && userType.equals("college")) {
	college = (College) session.getAttribute("college");
}

ApplicationContext context = WebApplicationContextUtils.getWebApplicationContext(getServletContext());
StudentDao studentDao = context.getBean(StudentDao.class);
AdminDao adminDao = context.getBean(AdminDao.class);
CourseDao courseDao = context.getBean(CourseDao.class);
StudentApplicationDao applicationDao = context.getBean(StudentApplicationDao.class);
StudentDocumentsDao documentDao = context.getBean(StudentDocumentsDao.class);
CollegeAvailableCourseDao collegeAvailableCourseDao = context.getBean(CollegeAvailableCourseDao.class);
CollegeDao collegeDao = context.getBean(CollegeDao.class);
AppliedCollegeDao appliedCollegeDao = context.getBean(AppliedCollegeDao.class);
%>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<nav class="navbar navbar-expand-lg ">

	<div class="container-fluid">
		<img src="resources/images/studentlogo.png" width="35" height="35"
			class="d-inline-block align-top" alt=""> <a
			class="navbar-brand" href="/"><p class="appname">e-Admission
				System</p></a>
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav mr-auto">


				<%
				if (userType != null && userType.equals("admin")) {
				%>
				<li class="nav-item active"><a class="nav-link" href="allforms"><span
						class="text-white">All Application Form</span> <span
						class="sr-only">(current)</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="addcourse"><span class="text-white">Add Course</span> <span
						class="sr-only">(current)</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="collegeregister"><span class="text-white">Register
							College</span> <span class="sr-only">(current)</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="addcollegecourse"><span class="text-white">Add
							College Course</span> <span class="sr-only">(current)</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="allcollege"><span class="text-white">View All
							College</span> <span class="sr-only">(current)</span></a></li>
				<%
				}

				if (userType != null && userType.equals("college")) {
				%>
				<li class="nav-item active"><a class="nav-link"
					href="appliedStudents"><span class="text-white">Applied
							Students</span> <span class="sr-only">(current)</span></a></li>
				<%
				}
				if (userType == null) {
				%>
				<li class="nav-item active"><a class="nav-link"
					href="adminlogin"><span class="text-white">Admin Login</span> <span
						class="sr-only">(current)</span></a></li>
						
						<li class="nav-item active"><a class="nav-link"
					href="collegelogin"><span class="text-white">College Login</span> <span
						class="sr-only">(current)</span></a></li>
				<%
				}
				%>

				<li class="nav-item ml-2">
					<a class="nav-link text-white" href="#" data-toggle="modal" data-target=".aboutusmodal">
						FAQ
					</a>
				</li>
				<li class="nav-item ml-2">
					<a class="nav-link text-white" href="#" data-toggle="modal" data-target=".contactusmodal">
						Contact Us
					</a>
				</li>

			</ul>

			<%
			if (userType != null && userType.equals("student")) {
			%>
			<ul class="navbar-nav ml-auto">

				<%
				StudentApplication studentApplication = applicationDao.findByStudentId(student.getId());
				if (studentApplication != null && studentApplication.getIsApproved().equals(ApprovalStatus.APPROVED.value())) {
				%>

				<li class="nav-item active"><a class="nav-link"
					href="applycollege"><span class="text-white">Apply
							College</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="appliedcollege"><span class="text-white">Applied
							College</span></a></li>

				<%
				}
				%>

				<li class="nav-item active"><a class="nav-link"
					href="registerStudentApplication"><span class="text-white">Register</span></a>
				</li>

				<li class="nav-item active"><a class="nav-link"
					href="addstudentdocument"><span class="text-white">Upload</span></a>
				</li>

				<li class="nav-item active"><a class="nav-link"
					href="myapplication"><span class="text-white">Application</span></a>
				</li>

				<li class="nav-item active"><a class="nav-link"
					href="myprofile"><span class="text-white">Profile</span></a></li>

				<li class="nav-item active"><a class="nav-link"
					href="changepassword"><span class="text-white">Change Password</span>
						<span class="sr-only">(current)</span></a></li>

			



				<%
				}

				 else if (userType == null) {
				%>


				<ul class="navbar-nav">
					<li class="nav-item active">
					  <a class="nav-link" href="studentregister">
						<i class="fas fa-user-plus text-white"></i>
						<span class="text-white"> Register</span>
					  </a>
					</li>
					<li class="nav-item active">
					  <a class="nav-link" href="studentlogin">
						<i class="fas fa-sign-in-alt text-white"></i>
						<span class="text-white"> Login</span>
					  </a>
					</li>
				  </ul>
				  
			</ul>

			<%
			}
			if(userType != null) {
			%>
			<li class="nav-item active" data-toggle="modal" data-target=".logout-modal">
				<a class="nav-link text-white" href="#">
				  <i class="fas fa-sign-out-alt"></i>
				  <span> Logout</span>
				</a>
			  </li>
			<%
			}  
			
			%>

		</div>
	</div>
</nav>

<!-- Logout modal -->

<div class="modal fade logout-modal" tabindex="-1" role="dialog"
	aria-labelledby="mySmallModalLabel" aria-hidden="true">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<div class="modal-header custom-bg-2 text-white text-center">
				<h5 class="modal-title" id="exampleModalLongTitle">Log Out</h5>
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body text-center text-color">
				<h5>Do you want to logout?</h5>

				<div class="text-center">
					<a href="logout"><button type="button"
							class="btn custom-bg-2 text-white">Yes</button></a>
					<button type="button" class="btn btn-secondary ml-5"
						data-dismiss="modal">No</button>
				</div>
			</div>
		</div>
	</div>
</div>

<!-- *********** -->

<!-- About us modal -->

<div class="modal fade aboutusmodal" tabindex="-1" role="dialog"
	aria-labelledby="mySmallModalLabel" aria-hidden="true">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header custom-bg-2 text-white text-center">
				<h5 class="modal-title" id="exampleModalLongTitle">FAQ</h5>
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="container">
					<div class="accordion">
						<div class="accordion-item active">
						  <div class="accordion-title">1. How do I register on the Odisha e-Admission Portal?</div>
						  <div class="accordion-content">
							<p>To register, simply click on the "Sign up now" link on the homepage and follow the instructions to create your account.</p>
						  </div>
						</div>
					
						<div class="accordion-item">
						  <div class="accordion-title">2. Can I apply to multiple colleges through the portal?</div>
						  <div class="accordion-content">
							<p>Yes, you can apply to multiple colleges and courses using a single application form on the portal.</p>
						  </div>
						</div>
					
						<div class="accordion-item">
						  <div class="accordion-title">3. How can I track the progress of my application?</div>
						  <div class="accordion-content">
							<p>You can track the progress of your application by logging into your account and checking your personalized dashboard, where you will receive updates on your application status.</p>
						  </div>
						</div>

						<div class="accordion-item">
							<div class="accordion-title">4. What do I do if I encounter technical difficulties during the application process?</div>
							<div class="accordion-content">
							  <p>If you encounter any technical difficulties, please contact our support team for assistance. You can find the contact details on the portal's homepage.</p>
							</div>
						  </div>
					  </div>
					  <script>
						document.addEventListener("DOMContentLoaded", function () {
  const items = document.querySelectorAll(".accordion-item");

  items.forEach((item) => {
    item.addEventListener("click", function () {
      if (!this.classList.contains("active")) {
        closeAllAccordions();
        this.classList.add("active");
      }
    });
  });

  // Open the first accordion item on load
  items[0].classList.add("active");
});

function closeAllAccordions() {
  const items = document.querySelectorAll(".accordion-item");
  items.forEach((item) => {
    item.classList.remove("active");
  });
}

					  </script>
				</div>
			</div>
			<div class="modal-footer">
				<div class="text-center">
					<button type="button" class="btn  custom-bg-2 text-white"
						data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
</div>
<!-- ********** -->

<!-- Contact us modal -->
<div class="modal fade contactusmodal" tabindex="-1" role="dialog" aria-labelledby="mySmallModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header custom-bg-2 text-white text-center">
                <h5 class="modal-title">Contact Us</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div class="container text-center text-color">
                    <p style="font-size: 18px;">
                        <span>
                            <img src="resources/images/phonee.png" style="width: 27px;" alt="img"> +91 9692174871 / +91 7377017291<br>
                            <img src="resources/images/emaill.png" style="width: 29px;" alt="img"> hksamantray@gmail.com
                        </span>
                    </p>
					<iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3741.1582099853144!2d85.84786357428611!3d20.335081811244002!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3a190bd5d989e7b1%3A0x3225c796cfbc176e!2sRaajdhani%20Engineering%20College%20%5BREC%5D%2C%20Bhubaneswar!5e0!3m2!1sen!2sin!4v1745162521620!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>                </div>
            </div>
            
            <div class="modal-body">
                <header>
                    <h1 class="text-center">Please Give Your Feedback</h1>
                    <p class="text-center">Please fill out the form so we can contact you</p>
                </header>
                <form id="survey-form">
                    <fieldset>
                        <label for="name_and_surname">Name and Surname</label>
                        <input id="name_and_surname" type="text" placeholder="Your answer" required class="form-control" />
                    </fieldset>
                    <fieldset>
                        <label for="phone_number">Phone Number</label>
                        <input id="phone_number" type="text" placeholder="Your answer" required class="form-control" />
                    </fieldset>
                    <fieldset>
                        <p class="pform">Did you find the registration process easy to navigate?</p>
                        <label for="own_vehicle_yes"><input type="radio" name="own_vehicle" id="own_vehicle_yes" value="yes" class="input-radio" />Yes</label>
                        <label for="own_vehicle_no"><input type="radio" name="own_vehicle" id="own_vehicle_no" value="no" class="input-radio" />No</label>
                    </fieldset>
                    <!-- More questions and fields -->
					<fieldset>
						<p class="pform">How satisfied are you with the user interface of the portal?</p>
						<label for="bicycle-vehicle_type"><input type="checkbox" name="vehicle_type" id="bicycle-vehicle_type" value="bicycle" class="input-checkbox" />Very satisfied</label>
						<br><label for="motorcycle-vehicle_type"><input type="checkbox" name="vehicle_type" id="motorcycle-vehicle_type" value="motorcycle" class="input-checkbox" />Satisfied</label>
						<br><label for="car-vehicle_type"><input type="checkbox" name="vehicle_type" id="car-vehicle_type" value="car" class="input-checkbox" />Not satisfied</label>
						<br><label for="i_don't_have_my_own_vehicle-vehicle_type"><input type="checkbox" name="vehicle_type" id="i_don't_have_my_own_vehicle-vehicle_type" value="i_don't_have_my_own_vehicle" class="input-checkbox" />Need improvement</label>
					</fieldset>
					<fieldset>
						<p class="pform">Would you recommend the Odisha e-Admission Portal to others?</p>
						<label for="already_working-yes"><input type="radio" name="already_working" id="already_working-yes" value="yes" class="input-radio" />Yes</label>
						<label for="already_working-no"><input type="radio" name="already_working" id="already_working-no" value="no" class="input-radio" />No</label>
					</fieldset>
					<fielset>
						<p class="pform">Were you able to find the desired courses and colleges easily?</p>
						<label for="weather_conditions-yes"><input type="radio" name="weather_conditions" id="weather_conditions-yes" value="yes" class="input-radio" />Yes</label>
						<label for="weather_conditions-no"><input type="radio" name="weather_conditions" id="weather_conditions-no" value="no" class="input-radio" />No</label>
					</fieldset>
					<fieldset>
						<p class="pform">I agree to share my feedback to the Developer for improvement purpose</p>
						<label for="personal_data-agree"><input type="checkbox" name="personal_data" id="personal_data-agree" value="agree" class="input-checkbox" />I agree</label>
					</fieldset>
					<fieldset>
						<p class="pform">Have an additional question or comment?</p>
					<textarea id="comments" name="comments" placeholder="Your answer" class="input-textarea"></textarea>
					</fieldset>
					<fieldset>
						<p class="pform">How did you find out about this portal?</p>
						<label for="facebook-ad"><input type="radio" name="ad" id="facebook-ad" value="facebook" class="input-radio" />College</label>
						<br><label for="instagram-ad"><input type="radio" name="ad" id="instagram-ad" value="instagram" class="input-radio" />Friend</label>
						<br><label for="kariera.mk-ad"><input type="radio" name="ad" id="kariera.mk-ad" value="kariera.mk" class="input-radio" />Teacher</label>
						<br><label for="reklama5-ad"><input type="radio" name="ad" id="reklama5-ad" value="reklama5" class="input-radio" />Tution</label>
						<br><label for="pazar3-ad"><input type="radio" name="ad" id="pazar3-ad" value="pazar3" class="input-radio" />Tv Advertisement</label>
						<br><label for="recommendation-ad"><input type="radio" name="ad" id="recommendation-ad" value="recommendation" class="input-radio" />Government portal</label>
					</fieldset>
                    <fieldset>
                        <button type="submit" class="btn custom-bg-2 text-white submit-button">Submit</button>
                    </fieldset>
                </form>
            </div>

            <div class="modal-footer">
                <div class="text-center">
                    <button type="button" class="btn custom-bg-2 text-white" data-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>
</div>


<!-- <div class="modal fade contactusmodal" tabindex="-1" role="dialog"
	aria-labelledby="mySmallModalLabel" aria-hidden="true">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<div class="modal-header custom-bg-2 text-white text-center">
				<h5 class="modal-title" id="exampleModalLongTitle">Contact Us</h5>
				<button type="button" class="close" data-dismiss="modal"
					aria-label="Close">
					<span aria-hidden="true">&times;</span>
				</button>
			</div>
			<div class="modal-body">
				<div class="container text-center text-color">
					<p style="font-size: 23px;">
						<span> <img src="resources/images/phonee.png"
							style="width: 27px;" alt="img">+91 9692174871 / +91
							7377017291<br> <img src="resources/images/emaill.png"
							style="width: 29px;" alt="img">hksamantray@gmail.com
						</span>
					</p>
					<iframe src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d3432.1050729557523!2d85.84076118369715!3d20.269737509240482!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3a19a74c2c02a90b%3A0x6807487d6b63d74a!2sBhubaneswar%20Railway%20Station!5e0!3m2!1sen!2sin!4v1713957732672!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade"></iframe>

				</div>
			</div>

			</form>
			<div class="modal-footer">
				<div class="text-center">
					<button type="button" class="btn custom-bg-2 text-white"
						data-dismiss="modal">Close</button>
				</div>
			</div>
		</div>
	</div>
</div> -->
<!-- ********** -->

