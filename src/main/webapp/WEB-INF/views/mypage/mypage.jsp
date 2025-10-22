<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta name="viewport" content="width=device-width, initial-scale=1" />
<meta charset="utf-8" />
<meta name="description" content="Chat application interface" />
<title>Admin Customers Page</title>
<link rel="stylesheet" href="resources/maincss/globals.css" />
<link rel="stylesheet" href="resources/maincss/style.css" />

<style>

	.cusTable {
		margin: 0 auto;
		margin-top: 30px;
		border-collapse: collapse;
		width: 100%;
		text-align: center;
		font-family: "Poppins", Helvetica;
		font-weight: 500;
		color: black;
		font-size: 20px;
	}
	
	thead {
		color: #babcc4;
	}
	
	.box .text-wrapper-300 {
		margin-left: 20px;
		margin-top: 25px;
		width: 259.08px;
		height: 43.89px;
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #000000;
		font-size: 22px;
		letter-spacing: -0.22px;
		line-height: normal;
	}
	
	.box .text-wrapper-301 {
		margin-left: 20px;
		margin-top: 10px;
		margin-bottom: 12px;
		width: 259.08px;
		height: 43.89px;
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #16c098;
		font-size: 15px;
		letter-spacing: -0.22px;
		line-height: normal;
	}
	
	body {
		font-family: "Poppins", Helvetica;
		font-weight: 600;
		color: #000000;
		margin: 0;
		display: flex;
	}
	
	.right {
		font-size: 23px;
	}
	
	.search-sort {
		display: flex;
		gap: 15px;
		margin-left: 70%;
	}
	
	.search-sort input, .search-sort select {
		padding: 8px;
		border: 1px solid #ccc;
		border-radius: 8px;
	}
	
	table {
		width: 100%;
		border-collapse: collapse;
		margin-top: 20px;
		font-size: 15px;
		font-weight: 100;
	}
	
	th, td {
		padding: 25px;
		text-align: left;
		border-bottom: 1px solid #eee;
	}
	
	.status-active {
		color: #008767;
		border: 1px solid #008767;
		background-color: #a6e7d8;
		padding: 6px 12px;
		font-size: 14px;
	}
	
	.status-inactive {
		color: #df0404;
		border: 1px solid #df0404;
		padding: 6px 12px;
		font-size: 14px;
		background-color: #ffc5c5;
	}
	
	.change-button {
	display: flex;
	width: 133.72px;
	align-items: center;
	justify-content: center;
	gap: 10px;
	padding: 4px 12px;
	position: relative;
	background-color: #b1effd61;
	border: 1px solid;
	border-color: #b1effd;
	}

	.change-button .change-button-text {
		position: relative;
		width: fit-content;
		margin-top: -1.00px;
		font-family: "Poppins-Medium", Helvetica;
		font-weight: 500;
		color: #9197b3;
		font-size: 14px;
		letter-spacing: -0.14px;
		line-height: normal;
	}
	
	.delete-button {
	display: flex;
	width: 133.72px;
	align-items: center;
	justify-content: center;
	gap: 10px;
	padding: 4px 12px;
	position: relative;
	background-color: #ff000061;
	border: 1px solid;
	border-color: #ff8585;
	}

	.delete-button .delete-button-text {
		position: relative;
		width: fit-content;
		margin-top: -1.00px;
		font-family: "Poppins-Medium", Helvetica;
		font-weight: 500;
		color: #9197b3;
		font-size: 14px;
		letter-spacing: -0.14px;
		line-height: normal;
	}
	
	.pagination {
		margin-top: 490px;
		text-align: right;
		margin-left: 0px;
		margin-right: 215px;
	}
	
	.pagination .bottom-button {
	    text-align: center;
		width: 133.72px;
		height: 30px;
		gap: 10px;
		padding: 4px 12px;
		background-color: #b1effd61;
		border: 1px solid;
		border-color: #b1effd;
	}
	
	.bottom-button .bottom-text {
		position: relative;
		margin-top: -1.00px;
		font-family: "Poppins-Medium", Helvetica;
		font-weight: 500;
		color: #9197b3;
		font-size: 14px;
		letter-spacing: -0.14px;
		line-height: normal;
	}
	
	.pagination button {
		padding: 8px 12px;
		margin: 0 4px;
		border: 1px solid #ccc;
		background: white;
		cursor: pointer;
	}
	
	.pagination button.active {
		background: #38bdf8;
		color: white;
	}
	
	.footer {
		margin-left: 50px;
		color: #b5b7c0;
		font-size: 14px;
	}
</style>

</head>
<body>
	<div class="box">
		<button type="button" class="open-sidebar-button"
			aria-label="Open sidebar">
			<img src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
				alt="" aria-hidden="true" />
		</button>
		<div class="group">
			<div class="div">
				<div class="rectangle"></div>
				<nav class="list-menu" aria-label="Primary navigation">
					<button type="button" class="list-menu-button" onclick="location.href='goMypage'">
						<img class="message-question"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper">Dashboard</span>
					</button>
				</nav>
				<nav class="list-menu-2" aria-label="Secondary navigation">
					<button type="button" class="list-menu-button-2" onclick="location.href='goMypageHelp'">
						<img class="element-square"
							src="https://c.animaapp.com/mgoqf50tgKocfE/img/message-question-1-1.svg"
							alt="" aria-hidden="true" /> <span class="text-wrapper-2">Help</span>
					</button>
				</nav>
				<div class="profile-divider" aria-hidden="true"></div>
				<div class="ellipse" aria-hidden="true"></div>
				<div class="group-2">
					<div class="text-wrapper-4">User</div>
					<div class="text-wrapper-5">General member</div>
				</div>
				<button type="button" class="chevron-down-button"
					aria-label="Expand user menu">
					<img class="chevron-down"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/chevron-down-2.svg"
						alt="" aria-hidden="true" />
				</button>
				<header class="group-3">
					<img class="setting"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/setting-1.svg"
						alt="" aria-hidden="true" />
					<h1 class="text-wrapper-6"><a href="/goAdmin">User</a></h1>
				</header>
				<button type="button" class="layout-right-button"
					aria-label="Toggle layout">
					<img class="layout-right"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/layout-right.svg"
						alt="" aria-hidden="true" />
				</button>
				<div class="vector" aria-hidden="true"></div>

			</div>
			
			<!-- Main Content -->
			<div class="main-content">
				<div class="text-wrapper-300">My Account</div>
				<div class="text-wrapper-301">Edit information</div>
				<table style="margin-top: 55px;">
					<thead>
						<tr>
							<th>Customer Name</th>
							<th>Password</th>
							<th>Phone Number</th>
							<th>Email</th>
							<th>Country</th>
							<th>Delete Account</th>
						</tr>
					</thead>
					<tbody>
						<tr>
							<td>Jane Cooper</td>
							<td><button class="change-button"><div class="change-button-text">Change</div></button></td>
							<td>(225) 555-0118</td>
							<td>jane@microsoft.com</td>
							<td>United States</td>
							<td><button class="delete-button"><div class="delete-button-text">Delete</div></button></td>
						</tr>

					</tbody>
				</table>

				<div class="pagination">
					<button class="bottom-button">
                			<div class="bottom-text">Accept</div>
                		</button>
				</div>
			</div>

			<aside class="right">
				<div>Hello User👋</div>


				<button type="button" class="notifications"
					aria-label="Notifications">
					<span class="badge" aria-label="1 new notification"></span>
				</button>
				<div class="calender">
					<img class="icon"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/icon-1.svg" alt=""
						aria-hidden="true" />
					<time class="text-wrapper-8" datetime="2022-05-19">19 May
						2022</time>
				</div>
				<button type="button" class="profile-button"
					aria-label="User profile">
					<img class="profile"
						src="https://c.animaapp.com/mgoqf50tgKocfE/img/profile.png"
						alt="User profile" />
				</button>
			</aside>
			<div class="ellipse-2" aria-hidden="true"></div>
			<img class="vector-3"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/vector-2.svg" alt=""
				role="presentation" /> <img class="group-4"
				src="https://c.animaapp.com/mgoqf50tgKocfE/img/group.png" alt=""
				role="presentation" />
		</div>
	</div>

	<script>
      const sidebar = document.querySelector('.box .div');
      const toggleButton = document.querySelector('.layout-right-button');
      const openButton = document.querySelector('.open-sidebar-button');
      const mainContent = document.querySelector('.main-content');
      const bottomBar = document.querySelector('.bottom-bar');
      const messageInput = document.querySelector('.message-input');
      const sendButton = document.querySelector('.send-button');
      const chatMessages = document.getElementById('chatMessages');
      let isSidebarOpen = true;

      // Sidebar toggle functionality
      toggleButton.addEventListener('click', () => {
        if (isSidebarOpen) {
          sidebar.style.transform = 'translateX(-260px)';
          openButton.classList.add('visible');
          mainContent.style.left = '0';
          bottomBar.style.left = '0';
          isSidebarOpen = false;
        } else {
          sidebar.style.transform = 'translateX(0)';
          openButton.classList.remove('visible');
          mainContent.style.left = '260px';
          bottomBar.style.left = '260px';
          isSidebarOpen = true;
        }
      });

      openButton.addEventListener('click', () => {
        sidebar.style.transform = 'translateX(0)';
        openButton.classList.remove('visible');
        mainContent.style.left = '260px';
        bottomBar.style.left = '260px';
        isSidebarOpen = true;
      });
    </script>
</body>
</html>
