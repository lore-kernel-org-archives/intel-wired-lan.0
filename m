Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3782606A33E
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 03:54:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=WN0rb/B1;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=lec2BZbe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D699740A4C;
	Thu,  3 Dec 2026 03:54:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FW2y7l7OX1aZ; Thu,  3 Dec 2026 03:54:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B564C40AA5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796270055;
	b=jL1D5btrKJCPExBbxWIY3f4kC8qYziRkmSnZpCYfuoIUta+5Lgzp52ZucI1eOah7IX+J
	 e0aG/ZJkNjbO7fxrYoqG73VouB5BpUY3AZAVnUSObyadY9ApLCprRme6CKc/cA0DdgGRh
	 xfMnv3ZsBdkoVLAiPvcbn2wEI5aXWxqhhA9sgOL5aFdqqUYQp/ovsUUAbKEznkXQ9tNfh
	 c3ZKhAfE549u5kFNqq8NIFOO0Xjyuor6PVg2TRRI+5O6G4dva1T6WYvX/U0qUPPyfqhrQ
	 /EG03VzKiAknu51mRrZjtW+RH4Uc/qANL1lhlVMrJjnysngD7FuHxcm1QqKXeIX5ZSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796270055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=KQwB2IgG3eDPQ4mdUDE93hibP5KrM6ugZ/Or3v/gHEo=;
	b=MdfUHCXP3taiA/wU80gGkFR2OfHCyp2cAVs0jlJRO5EFuK9Dgw//CAhb7cwb9lRA0VMj
	 GXd13hx8eb9lBFqGJT7aw7RcAvEMj+LdSdvPawKfIIoo80GqFsxBSomYYTFq6tmlO9/u7
	 bDwDT5PhrVX46SfPRFlCIXewK+MeU8xH97NFBTyTaw3vB/rfpYE4uIvmDOOmjAUCbIs0L
	 2DHXGyAAgf06bQpHa+aqzbttoixZatoX9Q/tHA9BYyUBkziup0VC5ZVJbtcfOhoz3qIm7
	 KtpQVJg+rlvNlPiDFPUS471Cu+cQiMB/PvErtkCHhaQXNOy3aMUVMxUkRD4zAF64xPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796270055;
	bh=KQwB2IgG3eDPQ4mdUDE93hibP5KrM6ugZ/Or3v/gHEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WN0rb/B1mBtty6DKCUlgrwHoxvvAqAArpdnX1SB1v/MdsxbqfS2iFKkBU+T+3plhD
	 xndSldAg/z7Cj4Gs8P+PCUBCzS8d6ej67qRPShzQljr9daXXdPhRyxmPO88kDxUfrx
	 W8l/v/rvNDeQl+0suTFGZWm36qheHy/bzwqi+cfJb6WbUk4olo+kiHw/OzPJUiIMW0
	 ychtfgl2gQreRprMsk5h4LpJFsmxp/NNX8OAe5nR+gVEKjz0Ub3eW+OJEo3efgim8B
	 JHyo8crkLbmd0YtFFX/XjE3/6gnlmXOqQ1+tZgBkCNBfWSfTusMgT9GYzKeh5TGyRi
	 MpJZ+pEeLdGqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B564C40AA5;
	Thu,  3 Dec 2026 03:54:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 33BDC109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 25EF1400DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cTQuAa97HPJt for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 03:54:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4DC8A4009D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com; envelope-from=aaron.ma@canonical.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=lec2BZbe
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4DC8A4009D
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:11 +0000 (UTC)
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com
 [209.85.167.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 8B7A43F751
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 03:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1796270049;
 bh=KQwB2IgG3eDPQ4mdUDE93hibP5KrM6ugZ/Or3v/gHEo=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=lec2BZbeLmKxYupUJDhjTXZNpE3qiYXdX+Mvx1T4V6U5PUr6PpSR3+gKEEYnElmuF
 V5MYaJWWbOOUE3uGHL+x4dZI1JMyKxdibbdEjqQpwmpJdVfP31mjh4NeCQHGBs2fX9
 pRLW8CezLiVKr6K+800vuAF5c1Bsar1IwMGnYp0QdcMMX0JXTNcF0e6SHVhgQualGN
 mpJf5IJ11z+JwZluaGTR0+8JRiSTYusNWEb/NbT9lK3klO0BUNbtxBzxtR25k523MG
 j9xh4eqNP5ZOuFcUmtZXofiJMBC1IvxkIdR9JNUyAQBRzCP7u5y1FwI5GxzTBC/+6V
 SnyD9FShXfiQS0yfemgN8bTpX2g9oL6zrcxZ/0MqXj+24LqwHaloCDBpHf8SUiMXtd
 lDARLG7pD/AfXkmEOGYZrfgT0G97YSj2I259b9HrJTIgtuDoQNw1KHToGb0zIeYuXK
 t/wvHLkMs0hFZjf+XBFMk/mzeL1W8lt5ixLfpe4+6OQSRrpME3Oi4QWN33TActdJ+F
 ly+qsicvska/4/lurN92g4eX7hbPv0SYLhH/7ohBw/HK4PrS8oHn2IrmzYJOOQtK56
 iV5P5GFPPT39zIs6NVz6IoQBhWsJKG59JkWbELnVrasyvXj9nsAcaQzGnz5VuwQj8A
 Lg3h8ZN/zUlysrQIY+aUh33w=
Received: by mail-lf1-f71.google.com with SMTP id
 2adb3069b0e04-5c34f9a98dcso326579e87.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 02 Dec 2026 19:54:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796270049; x=1796874849;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KQwB2IgG3eDPQ4mdUDE93hibP5KrM6ugZ/Or3v/gHEo=;
 b=klXwBSPQBaOXtnQDWDT3m6BLKKFumpO9TqKOt89aCeHr2Bzv01pvsBdNkwm2Znoin1
 z6gEOJyGUSaIAJ9fHIo31QgcuFHemiq3U53I7XvDj1j8ZtoxYUPrEoeYvR+kaE7pMcZ0
 cp03+Haqhwp+KP1yzQFosuHZmd2dIcudueoRhbzRpyak0ibCXexDuxeh6E6hxy+WO07x
 ANZd1OR9BtbM/k63K+6RMnJ9JF49te099KN/TYy6hAfL0go9T0/Tl/wJWuVDYGgzdW1Q
 Mjrz7Irl4sKEM1uN62N2wh/eK12quPTlu8uv0TARHmYW7uBI3sqCR4sGA0bLCJr/sU2h
 qLag==
X-Forwarded-Encrypted: i=1;
 AL+hErGCGcI7CQ6VgtaQqsNa+ab5Ai2CaFEo3MmlDRWG3pRHHt5OYi3lkIySlyQ4gsNkIlGDYmEXzQSNtUOrasPNkkc=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+sEAdkt1ErD7hGbiF2avjnQiaiJGeEazSNoICzYgqHmKM5z0KZ
 4Ay8t9lzTbE5RUaqvQbMsMyHidVGpa0B3J6ZWAAAZIqo4CcJWhe7HPsz3vvVK5gYFS6f9eQa9Yk
 u7V6XnEL3UYS+RMb91grCQw4gHpu2ToORAhNWYmzUJGCTJ5Rfb8pRGdbzCtkRdSnL4zMFl0ipKK
 653yw4HrzTOQ0=
X-Gm-Gg: AZFdTZcuY1h79Wi/AsLGFik/V7EAf7YtOL+qujMWnxCrrmaavBHddFhA7bYwYjIv+cX
 8jVj35HSYo3RA9AemrJ3fLLih0dSoR4reSt3vn685k/eWZKf32K91sAGTMLGPu4yD6u2+Ba2xKM
 xtMZVbAdDFBBD6NoyBGQ7y7w8p8wBHTLmT8DdvVfiMgDChUhmYnICGHwQtmhFg0VITjQMbvV2E3
 SBurPd4SeJnH0deEeFQyi6vGticcI2tQ7kBQYJmvGQpN1FMmHZBzFQdW8d/Y78rU9kk8Rud9e4z
 nLMbVm1zMK/lnIYHtWTOZXBjwChQNkQChyKgzE/k71T0BFypmQC+GW3J7X2fo4J3CkwGd5CRR69
 NWuleCsA5nYdnkw6g5jI98kKimFxt1YdGGd7tknOT9P7gl75S/c8gNzGOAgOtflYTnkms+4t6I4
 2K7p99cH2ms1SXzJcUquG2eizj95ClP6BSUp7ioHTw3UJqIK9i1ibzWLZKbj4yskp/kXzh+2los
 ++3EtBbZKj2dkylsEZvyM/s8E+7U/8FXGGn+rsp4T9J0A/LX+8ul4o2y1mmNn1CiZRKWW/0PG56
 /fKQcwkbOzHBbw==
X-Received: by 2002:a05:6512:a94:b0:5c1:4e4a:1321 with SMTP id
 2adb3069b0e04-5c379a1e447mr148303e87.37.1796270048840; 
 Wed, 02 Dec 2026 19:54:08 -0800 (PST)
X-Received: by 2002:a05:6512:a94:b0:5c1:4e4a:1321 with SMTP id
 2adb3069b0e04-5c379a1e447mr148295e87.37.1796270048446; 
 Wed, 02 Dec 2026 19:54:08 -0800 (PST)
Received: from u-ThinkPad-X1-Extreme-Gen-4i ([103.155.100.1])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd080528sm10087417e87.83.2026.12.02.19.54.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 19:54:06 -0800 (PST)
From: Aaron Ma <aaron.ma@canonical.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Cc: Henry Tieman <henry.w.tieman@intel.com>, intel-wired-lan@lists.osuosl.org
Subject: [PATCH net v3 2/2] ice: clear Flow Director entries before reset
 cleanup
Date: Thu,  3 Dec 2026 11:53:20 +0800
Message-ID: <20261203035320.187412-2-aaron.ma@canonical.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261203035320.187412-1-aaron.ma@canonical.com>
References: <20261203035320.187412-1-aaron.ma@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PF and VF Flow Director profiles keep handles to flow entries freed by
ice_clear_hw_tbls() during reset. If PF rebuild fails during system
resume before replay replaces them, driver unload dereferences a freed
entry:

  KASAN: maybe wild-memory-access in range [0xdead000000000108-...]
  RIP: ice_flow_rem_entry+0xaf/0x170 [ice]
  ice_fdir_erase_flow_from_hw+0x1ee/0x420 [ice]

By code inspection, VF Flow Director profiles are not replayed across
reset, and ice_fdir_replay_flows() uses hw_prof without checking
ice_flow_add_prof().

Free VF Flow Director profiles under vf->cfg_lock and invalidate PF
flow handles and profile IDs before ice_clear_hw_tbls(). Serialize PF
Flow Director updates, reset cleanup, and replay with hw->fdir_fltr_lock
across the service task lifetime, and check ice_flow_add_prof() during
replay.

Fixes: 148beb612031 ("ice: Initialize Flow Director resources")
Signed-off-by: Aaron Ma <aaron.ma@canonical.com>
---
v2 -> v3:
- Free VF Flow Director profiles under vf->cfg_lock before
  ice_clear_hw_tbls().
- Invalidate full prof->entry_h and prof->prof_id, and check
  ice_flow_add_prof() in ice_fdir_replay_flows().
- Hold hw->fdir_fltr_lock across PF Flow Director init, updates, reset
  cleanup, and replay, and tie its lifetime to ice_init_dev() and
  ice_deinit_dev().
- Drop Przemek's Reviewed-by due to substantial changes.

v1 -> v2:
- Acquire hw->fdir_fltr_lock in ice_fdir_clear_flow_handles() to
  synchronize with concurrent ethtool filter add/del.

 drivers/net/ethernet/intel/ice/ice.h          |   3 +-
 .../ethernet/intel/ice/ice_ethtool_ntuple.c   | 109 +++++++++++++-----
 drivers/net/ethernet/intel/ice/ice_main.c     |  32 +++--
 drivers/net/ethernet/intel/ice/virt/fdir.c    |  16 ++-
 drivers/net/ethernet/intel/ice/virt/fdir.h    |   2 +
 5 files changed, 119 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c08..9c43b7b530b96 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -1023,7 +1023,7 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi);
 int
 ice_fdir_write_fltr(struct ice_pf *pf, struct ice_ntuple_fltr *input, bool add,
 		    bool is_tun);
-void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena);
+int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena);
 int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd);
 int ice_get_ethtool_fdir_entry(struct ice_hw *hw, struct ethtool_rxnfc *cmd);
@@ -1032,6 +1032,7 @@ ice_get_fdir_fltr_ids(struct ice_hw *hw, struct ethtool_rxnfc *cmd,
 		      u32 *rule_locs);
 void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx);
 void ice_fdir_release_flows(struct ice_hw *hw);
+void ice_fdir_clear_flow_handles(struct ice_hw *hw);
 void ice_fdir_replay_flows(struct ice_hw *hw);
 void ice_fdir_replay_fltrs(struct ice_pf *pf);
 int ice_fdir_create_dflt_rules(struct ice_pf *pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
index 8805f0efe9773..38d7aea103ee6 100644
--- a/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
+++ b/drivers/net/ethernet/intel/ice/ice_ethtool_ntuple.c
@@ -286,8 +286,9 @@ void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx)
 {
 	int status, flow;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	if (!hw->fdir_prof)
-		return;
+		goto release_lock;
 
 	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
 		struct ice_fd_hw_prof *prof = hw->fdir_prof[flow];
@@ -322,6 +323,8 @@ void ice_fdir_rem_adq_chnl(struct ice_hw *hw, u16 vsi_idx)
 		}
 		prof->cnt--;
 	}
+release_lock:
+	mutex_unlock(&hw->fdir_fltr_lock);
 }
 
 /**
@@ -415,6 +418,25 @@ void ice_fdir_release_flows(struct ice_hw *hw)
 		ice_fdir_erase_flow_from_hw(hw, ICE_BLK_FD, flow);
 }
 
+/**
+ * ice_fdir_clear_flow_handles - clear handles freed during reset
+ * @hw: pointer to HW instance
+ */
+void ice_fdir_clear_flow_handles(struct ice_hw *hw)
+{
+	int flow;
+
+	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
+		struct ice_fd_hw_prof *prof = hw->fdir_prof[flow];
+
+		if (!prof)
+			continue;
+
+		memset(prof->entry_h, 0, sizeof(prof->entry_h));
+		memset(prof->prof_id, 0xff, sizeof(prof->prof_id));
+	}
+}
+
 /**
  * ice_fdir_replay_flows - replay HW Flow Director filter info
  * @hw: pointer to HW instance
@@ -431,16 +453,25 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
 		for (tun = 0; tun < ICE_FD_HW_SEG_MAX; tun++) {
 			struct ice_flow_prof *hw_prof;
 			struct ice_fd_hw_prof *prof;
-			int j;
+			int err, j;
 
 			prof = hw->fdir_prof[flow];
-			ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
-					  prof->fdir_seg[tun], TNL_SEG_CNT(tun),
-					  false, &hw_prof);
+			if (!prof->fdir_seg[tun])
+				continue;
+
+			err = ice_flow_add_prof(hw, ICE_BLK_FD, ICE_FLOW_RX,
+						prof->fdir_seg[tun],
+						TNL_SEG_CNT(tun), false,
+						&hw_prof);
+			if (err) {
+				dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
+					flow);
+				continue;
+			}
+			prof->prof_id[tun] = hw_prof->id;
 			for (j = 0; j < prof->cnt; j++) {
 				enum ice_flow_priority prio;
 				u64 entry_h = 0;
-				int err;
 
 				prio = ICE_FLOW_PRIO_NORMAL;
 				err = ice_flow_add_entry(hw, ICE_BLK_FD,
@@ -454,7 +485,6 @@ void ice_fdir_replay_flows(struct ice_hw *hw)
 						flow);
 					continue;
 				}
-				prof->prof_id[tun] = hw_prof->id;
 				prof->entry_h[j][tun] = entry_h;
 			}
 		}
@@ -1636,20 +1666,27 @@ void ice_fdir_del_all_fltrs(struct ice_vsi *vsi)
  * ice_vsi_manage_fdir - turn on/off flow director
  * @vsi: the VSI being changed
  * @ena: boolean value indicating if this is an enable or disable request
+ *
+ * Return: 0 on success, negative errno on failure.
  */
-void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
+int ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
 {
 	struct ice_pf *pf = vsi->back;
 	struct ice_hw *hw = &pf->hw;
 	enum ice_fltr_ptype flow;
-
-	if (ena) {
-		set_bit(ICE_FLAG_FD_ENA, pf->flags);
-		ice_fdir_create_dflt_rules(pf);
-		return;
-	}
+	int ret = 0;
 
 	mutex_lock(&hw->fdir_fltr_lock);
+	if (ena) {
+		if (ice_is_reset_in_progress(pf->state)) {
+			ret = -EBUSY;
+			goto release_lock;
+		}
+		set_bit(ICE_FLAG_FD_ENA, pf->flags);
+		ice_fdir_create_dflt_rules(pf);
+		goto release_lock;
+	}
+
 	if (!test_and_clear_bit(ICE_FLAG_FD_ENA, pf->flags))
 		goto release_lock;
 
@@ -1663,6 +1700,7 @@ void ice_vsi_manage_fdir(struct ice_vsi *vsi, bool ena)
 
 release_lock:
 	mutex_unlock(&hw->fdir_fltr_lock);
+	return ret;
 }
 
 /**
@@ -1758,13 +1796,14 @@ int ice_del_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	/* Do not delete filters during reset */
 	if (ice_is_reset_in_progress(pf->state)) {
+		mutex_unlock(&hw->fdir_fltr_lock);
 		dev_err(ice_pf_to_dev(pf), "Device is resetting - deleting Flow Director filters not supported during reset\n");
 		return -EBUSY;
 	}
 
-	mutex_lock(&hw->fdir_fltr_lock);
 	val = ice_ntuple_update_list_entry(pf, NULL, fsp->location);
 	mutex_unlock(&hw->fdir_fltr_lock);
 
@@ -1986,29 +2025,36 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!test_bit(ICE_FLAG_FD_ENA, pf->flags))
 		return -EOPNOTSUPP;
 
+	mutex_lock(&hw->fdir_fltr_lock);
 	/* Do not program filters during reset */
 	if (ice_is_reset_in_progress(pf->state)) {
 		dev_err(dev, "Device is resetting - adding Flow Director filters not supported during reset\n");
-		return -EBUSY;
+		ret = -EBUSY;
+		goto release_lock;
 	}
 
 	fsp = (struct ethtool_rx_flow_spec *)&cmd->fs;
 
-	if (ice_parse_rx_flow_user_data(fsp, &userdata))
-		return -EINVAL;
+	if (ice_parse_rx_flow_user_data(fsp, &userdata)) {
+		ret = -EINVAL;
+		goto release_lock;
+	}
 
-	if (fsp->flow_type & FLOW_MAC_EXT)
-		return -EINVAL;
+	if (fsp->flow_type & FLOW_MAC_EXT) {
+		ret = -EINVAL;
+		goto release_lock;
+	}
 
 	ret = ice_cfg_fdir_xtrct_seq(pf, fsp, &userdata);
 	if (ret)
-		return ret;
+		goto release_lock;
 
 	max_location = ice_get_fdir_cnt_all(hw);
 	if (fsp->location >= max_location) {
 		dev_err(dev, "Failed to add filter. The number of ntuple filters or provided location exceed max %d.\n",
 			max_location);
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto release_lock;
 	}
 
 	/* return error if not an update and no available filters */
@@ -2016,21 +2062,23 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	if (!ice_fdir_find_fltr_by_idx(hw, fsp->location) &&
 	    ice_fdir_num_avail_fltr(hw, pf->vsi[vsi->idx]) < fltrs_needed) {
 		dev_err(dev, "Failed to add filter. The maximum number of flow director filters has been reached.\n");
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto release_lock;
 	}
 
 	input = devm_kzalloc_obj(dev, *input);
-	if (!input)
-		return -ENOMEM;
+	if (!input) {
+		ret = -ENOMEM;
+		goto release_lock;
+	}
 
 	ret = ice_ntuple_set_input_set(vsi, fsp, input);
 	if (ret)
 		goto free_input;
 
-	mutex_lock(&hw->fdir_fltr_lock);
 	if (ice_fdir_is_dup_fltr(hw, input)) {
 		ret = -EINVAL;
-		goto release_lock;
+		goto free_input;
 	}
 
 	if (userdata.flex_fltr) {
@@ -2046,7 +2094,7 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	/* input struct is added to the HW filter list */
 	ret = ice_ntuple_update_list_entry(pf, input, fsp->location);
 	if (ret)
-		goto release_lock;
+		goto free_input;
 
 	ret = ice_fdir_write_all_fltr(pf, input, true);
 	if (ret)
@@ -2059,11 +2107,10 @@ int ice_add_ntuple_ethtool(struct ice_vsi *vsi, struct ethtool_rxnfc *cmd)
 	/* update sb-filters count, specific to ring->channel */
 	ice_update_per_q_fltr(vsi, input->orig_q_index, false);
 	list_del(&input->fltr_node);
+free_input:
+	devm_kfree(dev, input);
 release_lock:
 	mutex_unlock(&hw->fdir_fltr_lock);
-free_input:
-	if (ret)
-		devm_kfree(dev, input);
 
 	return ret;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index a664fbde49d17..a21b505395d9f 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -556,8 +556,12 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 
 	/* Disable VFs until reset is completed */
 	mutex_lock(&pf->vfs.table_lock);
-	ice_for_each_vf(pf, bkt, vf)
+	ice_for_each_vf(pf, bkt, vf) {
+		mutex_lock(&vf->cfg_lock);
 		ice_set_vf_state_dis(vf);
+		ice_vc_fdir_free_prof_all(vf);
+		mutex_unlock(&vf->cfg_lock);
+	}
 	mutex_unlock(&pf->vfs.table_lock);
 
 	if (ice_is_eswitch_mode_switchdev(pf)) {
@@ -602,7 +606,11 @@ ice_prepare_for_reset(struct ice_pf *pf, enum ice_reset_req reset_type)
 skip:
 
 	/* clear SW filtering DB */
+	mutex_lock(&hw->fdir_fltr_lock);
+	if (hw->fdir_prof)
+		ice_fdir_clear_flow_handles(hw);
 	ice_clear_hw_tbls(hw);
+	mutex_unlock(&hw->fdir_fltr_lock);
 	/* disable the VSIs and their queues that are not already DOWN */
 	set_bit(ICE_VSI_REBUILD_PENDING, ice_get_main_vsi(pf)->state);
 	ice_pf_dis_all_vsi(pf, false);
@@ -4398,16 +4406,18 @@ static int ice_init_fdir(struct ice_pf *pf)
 		goto err_vsi_open;
 	}
 
-	mutex_init(&pf->hw.fdir_fltr_lock);
-
+	mutex_lock(&pf->hw.fdir_fltr_lock);
 	err = ice_fdir_create_dflt_rules(pf);
-	if (err)
+	if (err) {
+		ice_fdir_release_flows(&pf->hw);
 		goto err_fdir_rule;
+	}
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 
 	return 0;
 
 err_fdir_rule:
-	ice_fdir_release_flows(&pf->hw);
+	mutex_unlock(&pf->hw.fdir_fltr_lock);
 	ice_vsi_close(ctrl_vsi);
 err_vsi_open:
 	ice_vsi_release(ctrl_vsi);
@@ -4431,8 +4441,6 @@ static void ice_deinit_fdir(struct ice_pf *pf)
 		pf->vsi[pf->ctrl_vsi_idx] = NULL;
 		pf->ctrl_vsi_idx = ICE_NO_VSI;
 	}
-
-	mutex_destroy(&(&pf->hw)->fdir_fltr_lock);
 }
 
 /**
@@ -4746,6 +4754,7 @@ int ice_init_dev(struct ice_pf *pf)
 		return -EIO;
 	}
 
+	mutex_init(&pf->hw.fdir_fltr_lock);
 	ice_start_service_task(pf);
 
 	return 0;
@@ -4754,6 +4763,7 @@ int ice_init_dev(struct ice_pf *pf)
 void ice_deinit_dev(struct ice_pf *pf)
 {
 	ice_service_task_stop(pf);
+	mutex_destroy(&pf->hw.fdir_fltr_lock);
 
 	/* Service task is already stopped, so call reset directly. */
 	ice_reset(&pf->hw, ICE_RESET_PFR);
@@ -6544,7 +6554,9 @@ ice_set_features(struct net_device *netdev, netdev_features_t features)
 	if (changed & NETIF_F_NTUPLE) {
 		bool ena = !!(features & NETIF_F_NTUPLE);
 
-		ice_vsi_manage_fdir(vsi, ena);
+		ret = ice_vsi_manage_fdir(vsi, ena);
+		if (ret)
+			return ret;
 		ena ? ice_init_arfs(vsi) : ice_clear_arfs(vsi);
 	}
 
@@ -7840,11 +7852,13 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		}
 
 		/* replay HW Flow Director recipes */
+		mutex_lock(&hw->fdir_fltr_lock);
 		if (hw->fdir_prof)
 			ice_fdir_replay_flows(hw);
 
 		/* replay Flow Director filters */
 		ice_fdir_replay_fltrs(pf);
+		mutex_unlock(&hw->fdir_fltr_lock);
 
 		ice_rebuild_arfs(pf);
 	}
@@ -8591,6 +8605,7 @@ static int ice_add_vsi_to_fdir(struct ice_pf *pf, struct ice_vsi *vsi)
 		return -EINVAL;
 
 	hw = &pf->hw;
+	mutex_lock(&hw->fdir_fltr_lock);
 	for (flow = 0; flow < ICE_FLTR_PTYPE_MAX; flow++) {
 		struct ice_fd_hw_prof *prof;
 		int tun, status;
@@ -8628,6 +8643,7 @@ static int ice_add_vsi_to_fdir(struct ice_pf *pf, struct ice_vsi *vsi)
 		dev_dbg(dev, "VSI idx %d added to fdir group %d\n", vsi->idx,
 			flow);
 	}
+	mutex_unlock(&hw->fdir_fltr_lock);
 
 	if (!added)
 		dev_dbg(dev, "VSI idx %d not added to fdir groups\n", vsi->idx);
diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.c b/drivers/net/ethernet/intel/ice/virt/fdir.c
index aeddb91528224..fca78c3ff2dd8 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.c
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.c
@@ -200,14 +200,24 @@ static void
 ice_vc_fdir_free_prof(struct ice_vf *vf, enum ice_fltr_ptype flow)
 {
 	struct ice_vf_fdir *fdir = &vf->fdir;
+	struct ice_fd_hw_prof *vf_prof;
+	struct device *dev;
+	int tun;
 
 	if (!fdir->fdir_prof)
 		return;
 
-	if (!fdir->fdir_prof[flow])
+	vf_prof = fdir->fdir_prof[flow];
+	if (!vf_prof)
 		return;
 
-	devm_kfree(ice_pf_to_dev(vf->pf), fdir->fdir_prof[flow]);
+	dev = ice_pf_to_dev(vf->pf);
+	for (tun = 0; tun < ICE_FD_HW_SEG_MAX; tun++) {
+		devm_kfree(dev, vf_prof->fdir_seg[tun]);
+		fdir->prof_entry_cnt[flow][tun] = 0;
+	}
+
+	devm_kfree(dev, vf_prof);
 	fdir->fdir_prof[flow] = NULL;
 }
 
@@ -215,7 +225,7 @@ ice_vc_fdir_free_prof(struct ice_vf *vf, enum ice_fltr_ptype flow)
  * ice_vc_fdir_free_prof_all - free all the profile for this VF
  * @vf: pointer to the VF structure
  */
-static void ice_vc_fdir_free_prof_all(struct ice_vf *vf)
+void ice_vc_fdir_free_prof_all(struct ice_vf *vf)
 {
 	struct ice_vf_fdir *fdir = &vf->fdir;
 	enum ice_fltr_ptype flow;
diff --git a/drivers/net/ethernet/intel/ice/virt/fdir.h b/drivers/net/ethernet/intel/ice/virt/fdir.h
index ac6dcab454b49..1d72522f2339a 100644
--- a/drivers/net/ethernet/intel/ice/virt/fdir.h
+++ b/drivers/net/ethernet/intel/ice/virt/fdir.h
@@ -45,6 +45,7 @@ int ice_vc_add_fdir_fltr(struct ice_vf *vf, u8 *msg);
 int ice_vc_del_fdir_fltr(struct ice_vf *vf, u8 *msg);
 void ice_vf_fdir_init(struct ice_vf *vf);
 void ice_vf_fdir_exit(struct ice_vf *vf);
+void ice_vc_fdir_free_prof_all(struct ice_vf *vf);
 void
 ice_vc_fdir_irq_handler(struct ice_vsi *ctrl_vsi,
 			union ice_32b_rx_flex_desc *rx_desc);
@@ -53,5 +54,6 @@ void ice_flush_fdir_ctx(struct ice_pf *pf);
 static inline void
 ice_vc_fdir_irq_handler(struct ice_vsi *ctrl_vsi, union ice_32b_rx_flex_desc *rx_desc) { }
 static inline void ice_flush_fdir_ctx(struct ice_pf *pf) { }
+static inline void ice_vc_fdir_free_prof_all(struct ice_vf *vf) { }
 #endif /* CONFIG_PCI_IOV */
 #endif /* _ICE_VIRTCHNL_FDIR_H_ */
-- 
2.55.0

