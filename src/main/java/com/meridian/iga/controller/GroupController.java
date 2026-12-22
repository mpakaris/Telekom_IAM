package com.meridian.iga.controller;

import com.meridian.iga.dto.UserDto;
import com.meridian.iga.model.Group;
import com.meridian.iga.service.GroupService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/groups")
@RequiredArgsConstructor
@Tag(name = "Groups", description = "Organisational groups and memberships")
public class GroupController {

    private final GroupService groupService;

    @GetMapping
    @Operation(summary = "List all groups")
    @ApiResponse(responseCode = "200", description = "List of groups")
    public List<Group> listGroups() {
        return groupService.getAllGroups();
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get group by ID")
    @ApiResponse(responseCode = "200", description = "Group found")
    @ApiResponse(responseCode = "404", description = "Group not found")
    public Group getGroup(@PathVariable UUID id) {
        return groupService.getGroupById(id);
    }

    @GetMapping("/{id}/members")
    @Operation(summary = "Get group members",
               description = "Returns all users who are members of the specified group")
    @ApiResponse(responseCode = "200", description = "List of group members")
    @ApiResponse(responseCode = "404", description = "Group not found")
    public List<UserDto> getGroupMembers(@PathVariable UUID id) {
        return groupService.getUsersInGroup(id).stream()
                .map(UserDto::from)
                .toList();
    }
}
