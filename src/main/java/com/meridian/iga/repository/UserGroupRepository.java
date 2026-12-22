package com.meridian.iga.repository;

import com.meridian.iga.model.UserGroup;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface UserGroupRepository extends JpaRepository<UserGroup, UserGroup.UserGroupId> {

    List<UserGroup> findByIdGroupId(UUID groupId);

    List<UserGroup> findByIdUserId(UUID userId);
}
