<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="utf-8" />
    <title>Forgot ID</title>
    <link rel="stylesheet" href="resources/css/globals.css" />
    <link rel="stylesheet" href="resources/css/styleguide.css" />
    <link rel="stylesheet" href="resources/css/style.css" />
    <script>
      function sendVerificationCode() {
        const email = document.getElementById('email').value;
        if (!email) {
          alert('이메일을 입력해주세요.');
          return;
        }
        // 여기에 인증번호 전송 로직 추가
        alert('인증번호가 전송되었습니다.');
      }

      function verifyCode() {
        const code = document.getElementById('verification-code').value;
        if (!code) {
          alert('인증번호를 입력해주세요.');
          return;
        }
        // 여기에 인증번호 확인 로직 추가
        alert('인증번호가 확인되었습니다.');
      }
    </script>
  </head>
  <body>
    <main class="box">
      <div class="group">
        <img
          class="rectangle"
          src="https://c.animaapp.com/mgof6cy3rFQqxX/img/rectangle-2756.png"
          alt="Decorative background"
        />
        <div class="frame">
          <div class="div">
            <img class="img" src="https://c.animaapp.com/mgof6cy3rFQqxX/img/frame-28984.svg" alt="Company logo" />
            <section class="sign-in-forms">
              <form class="sign-in-form-web" method="post" action="/forgot-id" novalidate>
                <div class="frame-2">
                  <h1 class="element">Find your ID</h1>
                  <div class="frame-3">
                    <div class="frame-4">
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Name</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="name"
                                    name="name"
                                    class="text-wrapper-2"
                                    placeholder="Enter your name"
                                    aria-label="Enter your name"
                                    required
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Email</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="email"
                                    id="email"
                                    name="email"
                                    class="text-wrapper-2"
                                    placeholder="Enter your email address"
                                    aria-label="Enter your email address"
                                    required
                                  />
                                </div>
                              </div>
                              <button type="button" class="verification-button" onclick="sendVerificationCode()">
                                <span class="verification-button-text">Send</span>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Verification Code</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="verification-code"
                                    name="verification-code"
                                    class="text-wrapper-2"
                                    placeholder="Enter verification code"
                                    aria-label="Enter verification code"
                                    required
                                  />
                                </div>
                              </div>
                              <button type="button" class="verification-button" onclick="verifyCode()">
                                <span class="verification-button-text">Verify</span>
                              </button>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    <div class="frame-7"></div>
                  </div>
                </div>
                <button type="submit" class="primary-button">
                  <span class="dis">Find ID</span>
                </button>
              </form>
              <div class="sign-up-offer">
                <span class="description-4">Remember your ID?</span>
                <a href="/membersLoginForm" class="description-5" style="color: #007AFF !important;">Sign in now</a>
              </div>
            </section>
          </div>
        </div>
      </div>
    </main>
  </body>
</html>
