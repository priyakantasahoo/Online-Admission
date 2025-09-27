<%@page import="com.onlineadmission.utility.DBContants.ApprovalStatus"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Home- Online Admission</title>
<%@ include file="./components/common_cs_js.jsp"%>
</head>
<body>
	<%@ include file="./components/navbar.jsp"%>
	<div id="carouselExampleIndicators" class="carousel slide"
		data-ride="carousel">
		<ol class="carousel-indicators">
			<li data-target="#carouselExampleIndicators" data-slide-to="0"
				class="active"></li>
			<li data-target="#carouselExampleIndicators" data-slide-to="1"></li>
			<li data-target="#carouselExampleIndicators" data-slide-to="2"></li>
		</ol>
		<div class="carousel-inner" style="width: 100%">
			<div class="carousel-item active">
				<img class="d-block w-100" src="resources/images/slide1.jpg"
					alt="First slide">
			</div>
			<div class="carousel-item">
				<img class="d-block w-100" src="resources/images/slide2.jpg"
					alt="Second slide">
			</div>
			<div class="carousel-item">
				<img class="d-block w-100" src="resources/images/slide3.jpg"
					alt="Third slide">
			</div>
		</div>
		<a class="carousel-control-prev" href="#carouselExampleIndicators"
			role="button" data-slide="prev"> <span
			class="carousel-control-prev-icon" aria-hidden="true"></span> <span
			class="sr-only">Previous</span>
		</a> <a class="carousel-control-next" href="#carouselExampleIndicators"
			role="button" data-slide="next"> <span
			class="carousel-control-next-icon" aria-hidden="true"></span> <span
			class="sr-only">Next</span>
		</a>
	</div>
	<%@ include file="./components/message.jsp"%>
   
   <%
    
   System.out.println(userType);
   
     if(userType != null && userType.equals("student")) {
    	System.out.println("user is not null");
    	StudentApplication studentApplication = applicationDao.findByStudentId(student.getId()); 
    	
    	
		if(studentApplication != null && studentApplication.getIsApproved().equals(ApprovalStatus.APPROVED.value())) {
			%>
		    <div class="text-center text-color">Your Application is <span class="text-success">APPROVED</span>,<a href="applycollege"><span class="text-danger">click here to Apply Colleges</span></a></div>

<%
}
	 }
   %>
   

    <div class="container-fluid mt-4 mb-5">
    <div class="row">
      <div class="col-md-2">
             <div class="list-group ">
                <a href="#" class="list-group-item  btn-primary"><h5>All Courses</h5></a>
               <%
               List<Course> courses = courseDao.findAll();
                    for(Course course: courses)
                    {    	
               %>      
                     <p class="border-b courses">
						<a href="#" class="list-group-item list-group-item-action"><%=course.getName()%></a>
					 </p>    
               <%
                    }
               %>
               </div>
         </div>
      
      
      <div class="col-md-10"> 
          <div class="container-fluid">

		<div class="row">
		
		    <div class="col-md-9">

				<div class="row ">
					<div class="col-md-7">
						<div class="mt-3 text-color">
							<h3>
								How It Works
							</h3>
						</div>
					</div>
				</div>

				<div class="text-color">
					<p class="paragraphtext">
						

                Registration: Create your account to start your journey.
<br><br>
Browse Courses: Explore available courses and colleges based on your preferences.
<br><br>
Apply: Submit your applications seamlessly to your desired institutions.
<br><br>
Track Progress: Stay updated on your application status through your personalized dashboard.
<br><br>
Admission: Receive notifications and updates on your admission status.
<br><br>

					</p>
				</div>
			</div>

			<div class="col-md-3">
				<img src="resources/images/landing_image.jpeg"
					style="max-height: 400px; max-width: 100%; width: auto;"
					class="card-img-top rounded mx-auto d-block m-2" alt="img">

			</div>

		</div>

	</div>

	<div class="container-fluid mt-3 mb-5">

		<div class="row mt-3">

			
			<div class="col-md-12">

				<div class="row ">
					<div class="col-md-7">
						<div class="mt-3 ">
							<h3 class="mt-3 text-color">
								About E-Admission
							</h3>
						</div>
					</div>
				</div>

				<div class="text-color">
					<p class="paragraphtext">
						1)Odisha e-Admission Portal is a state-of-the-art platform designed to revolutionize the college application process for students in Odisha. With a commitment to accessibility and transparency, we strive to make higher education dreams a reality for every aspiring student.<br>
						<br><br><br> 2) Why Choose Us?

						Simplicity: Our user-friendly interface makes applying to colleges a breeze.
						Comprehensive: Explore a wide range of courses and colleges, all in one place.
						Fairness: We ensure a fair and transparent admission process for all applicants.
						Supportive: Our dedicated team is here to assist you at every stage of your application journey.
						<br><br>
						<br><br>3) Explore Your Options

						Discover an extensive array of courses offered by esteemed colleges and universities across Odisha. Whether you're interested in engineering, arts, science, commerce, or any other field, you'll find the perfect fit for your aspirations.<br>
						
					</p>
				</div>
			</div>

		</div>

	</div>
      </div>
    </div>

	</div>
	
	<hr>
	
	 <%@ include file="./components/footer.jsp"%>

</body>
</html>