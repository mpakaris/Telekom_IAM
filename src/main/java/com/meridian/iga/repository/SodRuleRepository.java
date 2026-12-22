package com.meridian.iga.repository;

import com.meridian.iga.model.SodRule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface SodRuleRepository extends JpaRepository<SodRule, UUID> {

    @Query("SELECT s FROM SodRule s WHERE s.roleIdA = :roleId OR s.roleIdB = :roleId")
    List<SodRule> findRulesInvolving(@Param("roleId") UUID roleId);

    @Query("SELECT s FROM SodRule s WHERE (s.roleIdA = :roleA AND s.roleIdB = :roleB) OR (s.roleIdA = :roleB AND s.roleIdB = :roleA)")
    List<SodRule> findConflictBetween(@Param("roleA") UUID roleA, @Param("roleB") UUID roleB);
}
