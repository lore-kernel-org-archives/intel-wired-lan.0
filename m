Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7266606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 13:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=d6qLGVb4;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZkX1LXO1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEFCE81FF9;
	Thu, 10 Dec 2026 13:05:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id scEC5C576UYi; Thu, 10 Dec 2026 13:05:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1DB081FFE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907949;
	b=lU0JN8V2wP0BgvQzxWzlFv0Rsxe/OCIRQjX/OtITLFa6W9wFYYmXYylqOVMhtL1TrV6B
	 0VmVN4gxdBSLhia6RVSXpHmDO8ALLoMDeI9bkr2+H17w/VekrxorfN4kD1RT4kaq2UK2o
	 eUWygcTHJTrHqjjBIU3xrw5LqEN8Y8UUs5oRFkFdX0P2Jrxz4nVoc3zxJUxBAQgw0EDjd
	 A9/0J7CDglFRd/Abdqc1EeYzT/1Ffn9HujJjDpSdDu1NYs6O1JJXprUXfdnTGoLoDuegX
	 7ctqiUqPBz/t6u9CsISUZaAglXfZKRacKJ8/FJzhxjfhHYq3zFFYQW5WUYHOepJnbig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907949;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=P+GAFC1s09NhLzra/oJQExHwYQPgiVTf74wczNzoGgU=;
	b=Npe1qQOC7mnNoFnNtmynR/PbLMisqfIOSFfIlf0XYYXf/kfOiY5eclm5B04cFUtBFulE
	 8yrnN+sy8Rbiuq56tZZUB8uA2pN0Mo+HgVqdAwum0sTvrzRZWdgfRVsvfK/zKxRQqJHah
	 IsJCdhA80jZ2VLs9EMUwRu9QQqHXYXUFBvGFi0I1KiGxsNBSKKiYCF+Ro6QRgkRaB8X8x
	 bi5k7K79LSrmu/6nvLvXk8tUxW7TG1MK7AYmzyLNzGDxlJXhVCtUKZk87F7fu6Yv+HnfN
	 k2quToPxcKFFfUdyrPwnWUJ3zYiuKIDGVOS9WQrKPOJmBe2Wf0uYnmKwHXvr0oLXHGA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796907949;
	bh=P+GAFC1s09NhLzra/oJQExHwYQPgiVTf74wczNzoGgU=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=d6qLGVb4EhjsR2E6lCXTgwArcbNTr5GaDMRiUNE52Gnks8W37Xqm+6qaX5grpCY1g
	 bVVfPwghN3mYJSV1xeUI8hvH7IpeaxbrRGvyYGDAe2SHfQheW6QSaCGXGgsJ4jkW2c
	 vw8MZ79UX/8QVfRbxCY27ElC4i3ecsEIv7qEdZlrnjZ0XesTrJuRaV7scxnYWrUJPt
	 wPMWxYLFYL0axe3woy8rikkLvE8O0mKRDR5Tf9uRu5u2BMUMF9P1Nq3hfb896CRDly
	 H1ausGELUlTsjtfbHvuwcScyrClgu4hES9R6Grxrpy95FFMEOo16utTpraXiAYbu8f
	 vlIxdmm2mo2QQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1DB081FFE;
	Thu, 10 Dec 2026 13:05:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B5E02372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 13:05:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9C01740119
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 13:05:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sAqZODTYPo7h for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 13:05:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 67C4940071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.14
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.14;
 helo=mgamail.intel.com; envelope-from=karen.ostrowska@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=ZkX1LXO1
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 67C4940071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 13:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796907947; x=1828443947;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=P+GAFC1s09NhLzra/oJQExHwYQPgiVTf74wczNzoGgU=;
 b=ZkX1LXO1bd67/titjH1z4hpcPhKHMrrPzeGA1kmDAdeCslpwpwhp2k0V
 Z2yiDGRSHRCgVXJ2/xVSi2wdzYH9bPMvVWiQGYeh/Y2w87vaw/va6ynws
 Xssxiy0oCUzUy0oQHb/X+tVHRsz6J68Y5ETpuwwcP8DCZ9O+NgqBTUxVY
 /fT8VkP5H5Qv7aCOj7JcNtDaQZjf+eFRCvI1M1j12cPPyru97AJs8fKYQ
 m3LPa+OphUk94VxsYZk4OVK8aZCKNtgD3AF1uYpoZ5a0NmfALGASTi2Kw
 YDK/hlUjxkNP8jZljEB3kGatqx6CNKWYQP74IkHF/5pVeIByRGVB+tG31 w==;
X-CSE-ConnectionGUID: RS/xgDu9RsWlhEcBL1rZWA==
X-CSE-MsgGUID: w7YH/m2iSbKT7Qzwm+dXuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5888771"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5888771"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:05:46 -0800
X-CSE-ConnectionGUID: 2pUBofVoQ7KisqGf31ri8Q==
X-CSE-MsgGUID: IJfzSaZsQFm3AxjY7BeQSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="7069250"
Received: from os-delivery.igk.intel.com ([10.123.220.24])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 05:05:45 -0800
From: Karen Ostrowska <karen.ostrowska@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Subject: [PATCH iwl-net v2] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 14:05:36 +0100
Message-ID: <20261210130536.1319661-1-karen.ostrowska@intel.com>
X-Mailer: git-send-email 2.50.1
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Rx LLDP rule added via the LLDP filter control AQ command (used when
the generic filter cannot be added) is not part of the switch filter
replay, so it is lost on any reset handled by ice_rebuild(). Until the
driver is reloaded, LLDP frames are no longer delivered to the host (SW
DCBX, host LLDP agents), and removing the rule on driver unload or when
the FW LLDP agent is enabled fails:

  ice 0000:b1:00.0: Failed to remove Rx LLDP rule on VSI 12 error: -5

ICE_FLAG_LLDP_AQ_FLTR cannot tell whether a VSI has such a rule, as it
is PF-wide and may be set by a VF VSI. Track it per VSI instead, use it
to pick the removal method, and re-add the rule on the PF VSI after it
is rebuilt, under RTNL as the DCB rebuild does. VF VSIs need no restore
after a PF reset: their rule follows the VF's LLDP MAC filters, which are
re-added by the VF, so only clear their bit. A single VF reset keeps the
HW VSI and the rule, so remove the rule there before the VF re-adds it.

The bit is only changed when the AQ command succeeds, so a failed delete
on a VF VSI is retried on the next VF reset. On the PF VSI the bit is
cleared after a reset, which drops the rule, and set again only if the
rule is re-added; this is skipped while the FW LLDP agent is running.
The bit is also cleared after the PF reset done on devlink reinit. On
VF VSIs it is only changed under the VF's cfg_lock.

Tested on an E810-C for SFP [8086:1593], NVM 5.01.

Fixes: 34295a3696fb ("ice: implement new LLDP filter command")
Signed-off-by: Karen Ostrowska <karen.ostrowska@intel.com>
---
v2:
- keep a single Fixes tag (Przemek)
- drop code comments, the commit message covers them (Przemek)
- mention the tested hardware

 drivers/net/ethernet/intel/ice/devlink/devlink.c |  1 +
 drivers/net/ethernet/intel/ice/ice.h             |  1 +
 drivers/net/ethernet/intel/ice/ice_lib.c         | 14 +++++++++++---
 drivers/net/ethernet/intel/ice/ice_main.c        |  6 ++++++
 drivers/net/ethernet/intel/ice/ice_vf_lib.c      |  5 +++++
 5 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 72d8d1e5ed09..1676d50c2608 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -462,6 +462,7 @@ static void ice_devlink_reinit_down(struct ice_pf *pf)
 	ice_deinit_pf(pf);
 	ice_deinit_hw(&pf->hw);
 	ice_deinit_dev(pf);
+	clear_bit(ICE_VSI_RX_LLDP_AQ, ice_get_main_vsi(pf)->state);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index ac52437dd55e..7a9031054d65 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -322,6 +322,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_RX_LLDP_AQ,
 	ICE_VSI_STATE_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_lib.c b/drivers/net/ethernet/intel/ice/ice_lib.c
index 024d93c64aa9..1240f3af40bd 100644
--- a/drivers/net/ethernet/intel/ice/ice_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_lib.c
@@ -2176,7 +2176,14 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool tx, bool create)
 		status = eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_TX,
 				  ICE_DROP_PACKET);
 	} else {
-		if (!test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags)) {
+		bool use_aq;
+
+		if (create)
+			use_aq = test_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
+		else
+			use_aq = test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
+		if (!use_aq) {
 			status = eth_fltr(vsi, ETH_P_LLDP, ICE_FLTR_RX,
 					  ICE_FWD_TO_VSI);
 			if (!status || !create)
@@ -2188,9 +2195,10 @@ void ice_vsi_cfg_sw_lldp(struct ice_vsi *vsi, bool tx, bool create)
 		}
 
 		status = ice_lldp_fltr_add_remove(&pf->hw, vsi, create);
-		if (!status)
+		if (!status) {
 			set_bit(ICE_FLAG_LLDP_AQ_FLTR, pf->flags);
-
+			assign_bit(ICE_VSI_RX_LLDP_AQ, vsi->state, create);
+		}
 	}
 
 report:
diff --git a/drivers/net/ethernet/intel/ice/ice_main.c b/drivers/net/ethernet/intel/ice/ice_main.c
index 154d24bbf850..6c6b66820a7d 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7789,6 +7789,12 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_vsi_rebuild;
 	}
 
+	rtnl_lock();
+	if (vsi && test_and_clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state) &&
+	    !test_bit(ICE_FLAG_FW_LLDP_AGENT, pf->flags))
+		ice_vsi_cfg_sw_lldp(vsi, false, true);
+	rtnl_unlock();
+
 	if (reset_type == ICE_RESET_PFR) {
 		err = ice_rebuild_channels(pf);
 		if (err) {
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index b91eec0adf51..ca692e90a8c4 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -268,6 +268,9 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
 
 	vsi->flags = ICE_VSI_FLAG_NO_INIT;
 
+	if (test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state))
+		ice_vsi_cfg_sw_lldp(vsi, false, false);
+
 	ice_vsi_decfg(vsi);
 	ice_fltr_remove_all(vsi);
 
@@ -299,6 +302,8 @@ static int ice_vf_rebuild_vsi(struct ice_vf *vf)
 	if (WARN_ON(!vsi))
 		return -EINVAL;
 
+	clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
 	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {
 		dev_err(ice_pf_to_dev(pf), "failed to rebuild VF %d VSI\n",
 			vf->vf_id);

base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.50.1

