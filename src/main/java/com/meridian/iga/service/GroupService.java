package com.meridian.iga.service;

import com.meridian.iga.exception.ResourceNotFoundException;
import com.meridian.iga.model.Group;
import com.meridian.iga.model.User;
import com.meridian.iga.repository.GroupRepository;
import com.meridian.iga.repository.UserGroupRepository;
import com.meridian.iga.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class GroupService {

    private final GroupRepository groupRepository;
    private final UserGroupRepository userGroupRepository;
    private final UserRepository userRepository;

    public List<Group> getAllGroups() {
        return groupRepository.findAll();
    }

    public Group getGroupById(UUID id) {
        return groupRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Group not found: " + id));
    }

    public Group getGroupByName(String name) {
        return groupRepository.findAll().stream()
                .filter(g -> g.getName().equals(name))
                .findFirst()
                .orElseThrow(() -> new ResourceNotFoundException("Group not found: " + name));
    }

    public List<User> getUsersInGroup(UUID groupId) {
        groupRepository.findById(groupId)
                .orElseThrow(() -> new ResourceNotFoundException("Group not found: " + groupId));

        List<UUID> userIds = userGroupRepository.findByIdGroupId(groupId).stream()
                .map(ug -> ug.getId().getUserId())
                .toList();

        return userRepository.findAllById(userIds);
    }
}
