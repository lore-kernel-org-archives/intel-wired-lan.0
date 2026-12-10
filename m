Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07521606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 10:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=n3k8/jk1;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NTu2WLuN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D571040411;
	Thu, 10 Dec 2026 10:15:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mc6WMrif0orT; Thu, 10 Dec 2026 10:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2199A40B0E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796897713;
	b=nAz81DUHxQuHvrKfarzVOVuDE04NSBwqhYUyyUphx54uaIVGh0773qOPMnNN32F/fdBk
	 a7sRHWZTQEi/Gd+rNwiVyOQXeiFtmhBaqkRsEGfYwDJUQn6LwVGEUGUY4RpQ8Uso8t9Ex
	 UMbzL3FGsMtiqGnaLdr3EiTSK9DusVPw2+iNTPlrQK2C1UVYQt1SLOd2IukxSz9xAcvxf
	 pc59q+L8NVajiIvRpsoNBSAfaOVXHyhdm7H8xoTwJRvDxqF1OYohHTa8RkGCdfLDtXf62
	 /47CrVButcwOt9hD94mDvrCDIODbbFDNmMj9vAoE/7UyjjR5/ErTovNLqJJqjJGkm2g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796897713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9RTUeBa5KgaJzKiOULP00pRJsMa0vWBCt1LOPUWLjsk=;
	b=O6m36I/Y8nunrdhV82kTYjeVMycsGw9IcpyuzntcWEUZH1eBxCIOpEtpitBcmuEU0JHu
	 FfhQXrx0uIokmYOBqwLU+wXmX8AJVyzzE8jOJLcKzAZoMHv8buMTOruVzUgJX+byYdQD6
	 DNWsA5UDIW8/zT8npf6c5tNb224O9C3GXDaXyyW0x5NjiC0U3Jn/PfaEOm6bqMCa46az+
	 RiW3xb8m81BarfGqjNUWWaxH5O7+IckCTizgvE1Yo6WPZw20B9JVJzJgXnzS8WHdpOSzI
	 OUudueeVsh3RMwWj04QP9sGseTcRtXhZAgWO3Y/6MCoyALKlbIQfeHgn3vv6C4UVbYw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NTu2WLuN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796897713;
	bh=9RTUeBa5KgaJzKiOULP00pRJsMa0vWBCt1LOPUWLjsk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n3k8/jk1o5+mSCRUI9ooQJv+0PppdT0Nbyv7Zt6BkMlZ3URxa9r+y5cY/kWVpZPd3
	 598ez5vRmnRiqzTSaQcMMpm4CtRn3OPo+Zsw5KrwdHCy7PUC1HsL6XJZuQ4gLPpeyw
	 HGCyWCVgTDC/y58x1CuNsMV3AWd2f16cIAbxkp6kRNkwIkEgaVni5aH6dph3ksAl8B
	 HiNNMu4+ll56AtVe64B1OPd31zOpwbkfl6m7dYwt+z9a4akylkIOh6fReo0tWFbvXb
	 T4Id+ircuxUmTzubgxQVY1762NG8LpzEN+a4Www+RwsChDyOewzV+m66fn9MTWCQxB
	 Jx6a9gg7G4e4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2199A40B0E;
	Thu, 10 Dec 2026 10:15:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9FED036A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:15:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 91EAB40411
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfGsCgBU8Yd4 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 10:15:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C71AE40BAE
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.11
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.11;
 helo=mgamail.intel.com; envelope-from=karen.ostrowska@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=NTu2WLuN
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C71AE40BAE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 10:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796897711; x=1828433711;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=9RTUeBa5KgaJzKiOULP00pRJsMa0vWBCt1LOPUWLjsk=;
 b=NTu2WLuN2PbIE7C/8Q4Gn3MJYhEsVYCzCtnSa1t3555rbgUtEgC4mbaY
 uaTarHDk8q961RJTEk4JJSZC5LqmaKhqi44z6TaKOvkhLVw0qQIiPr27c
 HOZEivQGLVHvdJ4CevDJZjwU3Gl2AalUcSZb53ZRqn4dsK7QfgPMiIghU
 K6EIa8pi6Jr8h8eGKFIA8COnddQoK2736s6MYjQpyRMOwDcj5JiOUPzKn
 yoTl9gp1b0wpM1BQ0Cu4J8ely85gdcsVJXOE6xkaZ2xMuP+lV/pTh8q4f
 xTkzvn7HjY8oJKpPqFEH6980kyjajII4FPcUwUPEQdQYeZ7qrbUOFCLpx Q==;
X-CSE-ConnectionGUID: J+t42Ug4S7SNTAjG0U7QFw==
X-CSE-MsgGUID: TvZkcPFwQLiqbKcIoLEX+A==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5799490"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5799490"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:15:10 -0800
X-CSE-ConnectionGUID: 3zdU8QspRYi2XUbQ6ISHMQ==
X-CSE-MsgGUID: EEVWW9JnQ1uwdyOFbyg0CA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15571658"
Received: from os-delivery.igk.intel.com ([10.123.220.24])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:15:08 -0800
From: Karen Ostrowska <karen.ostrowska@intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com
Subject: [PATCH iwl-net] ice: restore AQ-based Rx LLDP rule after reset
Date: Thu, 10 Dec 2026 11:15:00 +0100
Message-ID: <20261210101501.1314320-1-karen.ostrowska@intel.com>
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

Fixes: 34295a3696fb ("ice: implement new LLDP filter command")
Fixes: 4d5a1c4e6d49 ("ice: do not add LLDP-specific filter if not necessary")
Signed-off-by: Karen Ostrowska <karen.ostrowska@intel.com>
---
 drivers/net/ethernet/intel/ice/devlink/devlink.c |  2 ++
 drivers/net/ethernet/intel/ice/ice.h             |  1 +
 drivers/net/ethernet/intel/ice/ice_lib.c         | 14 +++++++++++---
 drivers/net/ethernet/intel/ice/ice_main.c        |  7 +++++++
 drivers/net/ethernet/intel/ice/ice_vf_lib.c      |  7 +++++++
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 72d8d1e5ed09..bbf8acb47a41 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -462,6 +462,8 @@ static void ice_devlink_reinit_down(struct ice_pf *pf)
 	ice_deinit_pf(pf);
 	ice_deinit_hw(&pf->hw);
 	ice_deinit_dev(pf);
+	/* The PFR in ice_deinit_dev() dropped the AQ-based Rx LLDP rule */
+	clear_bit(ICE_VSI_RX_LLDP_AQ, ice_get_main_vsi(pf)->state);
 }
 
 /**
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index ac52437dd55e..cc5c52e7a744 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -322,6 +322,7 @@ enum ice_vsi_state {
 	ICE_VSI_MMAC_FLTR_CHANGED,
 	ICE_VSI_PROMISC_CHANGED,
 	ICE_VSI_REBUILD_PENDING,
+	ICE_VSI_RX_LLDP_AQ,		/* Rx LLDP rule installed via AQ */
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
index 154d24bbf850..73f2cc912505 100644
--- a/drivers/net/ethernet/intel/ice/ice_main.c
+++ b/drivers/net/ethernet/intel/ice/ice_main.c
@@ -7789,6 +7789,13 @@ static void ice_rebuild(struct ice_pf *pf, enum ice_reset_req reset_type)
 		goto err_vsi_rebuild;
 	}
 
+	/* The AQ-based Rx LLDP rule is not covered by switch filter replay */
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
index b91eec0adf51..2be3a38d89fb 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -268,6 +268,10 @@ static int ice_vf_reconfig_vsi(struct ice_vf *vf)
 
 	vsi->flags = ICE_VSI_FLAG_NO_INIT;
 
+	/* The HW VSI is kept, and with it the AQ-based Rx LLDP rule */
+	if (test_bit(ICE_VSI_RX_LLDP_AQ, vsi->state))
+		ice_vsi_cfg_sw_lldp(vsi, false, false);
+
 	ice_vsi_decfg(vsi);
 	ice_fltr_remove_all(vsi);
 
@@ -299,6 +303,9 @@ static int ice_vf_rebuild_vsi(struct ice_vf *vf)
 	if (WARN_ON(!vsi))
 		return -EINVAL;
 
+	/* The PF reset dropped the AQ-based Rx LLDP rule */
+	clear_bit(ICE_VSI_RX_LLDP_AQ, vsi->state);
+
 	if (ice_vsi_rebuild(vsi, ICE_VSI_FLAG_INIT)) {
 		dev_err(ice_pf_to_dev(pf), "failed to rebuild VF %d VSI\n",
 			vf->vf_id);

base-commit: 7ad4176ddca210b59bed4534a05e3b6aff6728ce
-- 
2.50.1

