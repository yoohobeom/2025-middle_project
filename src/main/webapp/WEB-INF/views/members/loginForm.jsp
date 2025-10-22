<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <meta charset="utf-8" />
    <title>Sign In</title>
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
              <form class="sign-in-form-web" method="post" action="/signin" novalidate>
                <div class="frame-2">
                  <h1 class="element">Nice to see you again</h1>
                  <div class="frame-3">
                    <div class="frame-4">
                      <div class="input-configurator">
                        <div class="input-configurator-2">
                          <div class="satellite-input">
                            <span class="text-wrapper">Login</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="text"
                                    id="email-phone"
                                    name="t_id"
                                    class="text-wrapper-2"
                                    placeholder="Email or phone number"
                                    aria-label="Email or phone number"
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
                            <span class="text-wrapper">Password</span>
                          </div>
                          <div class="regular-input-double-wrapper">
                            <div class="regular-input-double">
                              <div class="placeholder-value">
                                <div class="frame-5">
                                  <input
                                    type="password"
                                    id="password"
                                    name="t_pw"
                                    class="text-wrapper-2"
                                    placeholder="Enter password"
                                    aria-label="Enter password"
                                    required
                                  />
                                </div>
                              </div>
                            </div>
                          </div>
                        </div>
                      </div>
                    </div>
                    <div class="frame-6">
                      <div class="switcher-item-left">
                        <label class="switcher" for="remember-me">
                          <input type="checkbox" id="remember-me" name="remember-me" class="switcher-input" />
                          <span class="knob-icon">
                            <span class="knob"></span>
                          </span>
                        </label>
                        <label for="remember-me" class="description" style="cursor: pointer;">Remember me</label>
                      </div>
                      <a href="/membersFindIdForm" class="description-2" style="color: #007AFF !important;">Forgot id?</a>
                    </div>
                    <a href="/membersFindPwForm" class="description-3" style="color: #007AFF !important;">Forgot password?</a>
                    <div class="frame-7"></div>
                  </div>
                </div>
                <button type="submit" class="primary-button">
                  <span class="dis">Sign in</span>
                </button>
                <div class="nav" role="separator"></div>
                <div class="google-big-button-wrapper">
                  <button type="button" class="google-big-button">
                    <span class="frame-8">
                      <img
                        class="other-pay-method"
                        src="https://c.animaapp.com/mgof6cy3rFQqxX/img/other-pay-method.svg"
                        alt="Google logo"
                      />
                      <span class="p">Or sign in with Google</span>
                    </span>
                  </button>
                </div>
              </form>
              <div class="sign-up-offer">
                <span class="description-4">Dont have an account?</span>
                <a href="/membersSignUpForm" class="description-5" style="color: #007AFF !important;">Sign up now</a>
              </div>
            </section>
          </div>
        </div>
      </div>
    </main>
  </body>
</html>
