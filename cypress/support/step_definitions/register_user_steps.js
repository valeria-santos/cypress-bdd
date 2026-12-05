// 2-Transformar o gherkin em método/ação
/// <reference types="cypress" />
import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";
import register_user_page from "../pages/register_user_page";

Given("I am on register screen", () => {
  register_user_page.accessRegister();
});

When("I click on Register", () => {
  register_user_page.clickRegister();
});

When("I fill name {string}", (name) => {
  register_user_page.fillName(name);
});

When("I fill email {string}", (email) => {
  register_user_page.fillEmail(email);
});

When("I fill password {string}", (password) => {
  register_user_page.fillPassword(password);
});

Then("I should see message {string} on register", (message) => {
  register_user_page.checkErrorMessage(message);
});

Then("I see success message on register", (name) => {
  register_user_page.checkSuccessMessage(name);
});
