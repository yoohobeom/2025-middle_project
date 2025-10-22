<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="utf-8" />
    <title>Forgot Password</title>
    <link rel="stylesheet" href="resources/css/globals.css" />
    <link rel="stylesheet" href="resources/css/styleguide.css" />
    <link rel="stylesheet" href="resources/css/style.css" />
    <script>
      document.addEventListener('DOMContentLoaded', function() {
        const checkbox = document.getElementById('remember-me');
        const switcher = document.querySelector('.switcher');
        const knobIcon = document.querySelector('.knob-icon');

        if (checkbox && switcher && knobIcon) {
          checkbox.addEventListener('change', function() {
            if (this.checked) {
              switcher.style.backgroundColor = '#007AFF';
              knobIcon.style.left = '1.375rem';
            } else {
              switcher.style.backgroundColor = '#f2f2f2';
              knobIcon.style.left = '0.125rem';
            }
          });
        }
      });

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
        
        // 테스트용 인증번호: 0000
        if (code === '0000') {
          alert('인증번호가 확인되었습니다.');
          document.getElementById('password-fields').style.display = 'flex';
          document.getElementById('confirm-password-fields').style.display = 'flex';
        } else {
          alert('인증번호가 올바르지 않습니다.');
        }
      }

      function checkPasswordMatch() {
        const newPassword = document.getElementById('new-password').value;
        const confirmPassword = document.getElementById('confirm-password').value;
        const matchMessage = document.getElementById('password-match-message');
        const matchText = document.getElementById('match-text');

        if (confirmPassword) {
          if (newPassword === confirmPassword) {
            matchMessage.style.display = 'block';
            matchMessage.style.color = '#26a212';
            matchText.textContent = '비밀번호가 일치합니다';
          } else {
            matchMessage.style.display = 'block';
            matchMessage.style.color = '#ff3b30';
            matchText.textContent = '비밀번호가 불일치합니다';
          }
        } else {
          matchMessage.style.display = 'none';
        }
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
              <form class="sign-in-form-web" method="post" action="/forgot-password" novalidate>
                <div class="frame-2">
                  <h1 class="element">Reset your password</h1>
                  <div class="frame-3">
                    <div class="frame-4">
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">ID</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="user-id"
                                    name="user-id"
                                    class="text-wrapper-2"
                                    placeholder="Enter your ID"
                                    aria-label="Enter your ID"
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
                      <div class="input-configurator" id="password-fields" style="display: none;">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">New Password</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="password"
                                    id="new-password"
                                    name="new-password"
                                    class="text-wrapper-2"
                                    placeholder="Enter new password"
                                    aria-label="Enter new password"
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                      <div class="input-configurator" id="confirm-password-fields" style="display: none;">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Confirm Password</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="password"
                                    id="confirm-password"
                                    name="confirm-password"
                                    class="text-wrapper-2"
                                    placeholder="Confirm new password"
                                    aria-label="Confirm new password"
                                    oninput="checkPasswordMatch()"
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                          <div id="password-match-message" style="padding: 0 1rem; margin-top: 0.25rem; font-size: 0.75rem; display: none;">
                            <span id="match-text"></span>
                          </div>
                        </div>
                      </div>
                    </div>
                    <div class="frame-7"></div>
                  </div>
                </div>
                <button type="submit" class="primary-button">
                  <span class="dis">Reset Password</span>
                </button>
              </form>
              <div class="sign-up-offer">
                <span class="description-4">Remember your password?</span>
                <a href="/membersLoginForm" class="description-5" style="color: #007AFF !important;">Sign in now</a>
              </div>
            </section>
          </div>
        </div>
      </div>
    </main>
  </body>
</html>
