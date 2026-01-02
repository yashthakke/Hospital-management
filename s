package com.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.servlet.view.RedirectView;

/**
 * BaseController automatically checks admin session for all pages.
 */
public abstract class BaseController {

    /**
     * This method runs before every controller method in subclasses.
     * If admin is not logged in, it automatically sets a redirect.
     */
    @ModelAttribute("adminCheck")
    public RedirectView checkAdmin(HttpSession session, RedirectAttributes redirectAttributes) {
        Integer adminId = (Integer) session.getAttribute("adminID");
        if (adminId == null) {
            redirectAttributes.addFlashAttribute("errorMessage", "Please log in as admin to continue.");
            return new RedirectView("/login");
        }
        // Return null if admin is logged in — no redirect
        return null;
    }

    /**
     * Helper method to get admin ID
     */
    protected Integer getAdminId(HttpSession session) {
        return (Integer) session.getAttribute("adminID");
    }
}



package com.controller;

import com.entity.TestEntity;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;

@Controller
public class TestController extends BaseController {

    @GetMapping("/Test")
    public String viewTest(Model model) {
        // admin is guaranteed to be logged in if this runs
        model.addAttribute("test", new TestEntity());
        return "AddTest";
    }

    @PostMapping("/saveTest")
    public String saveTest(@ModelAttribute("test") TestEntity test, HttpSession session) {
        // admin is guaranteed to be logged in here too
        Integer adminId = getAdminId(session); // can safely use adminId

        // TODO: save test entity
        return "redirect:/TestList";
    }
}
