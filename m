Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907AC606A327
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dYMqlty9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S/0VG2vZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6C50740C0D;
	Thu, 10 Dec 2026 11:14:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtv2ZpjXRDnU; Thu, 10 Dec 2026 11:14:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 80A6240C54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901275;
	b=Aumnos8yh5nCTX51fofCQRXbGQDMH4PzzmD48JxRP2wuUUmrLSgG0dZ84LaIhrpuP9Va
	 ga9wjpasDuqzIA2IGf8A4Zbmx7xYIc9PvkqxEDBzqRMN598NCN8U6uqXyDeblWms7GAba
	 X430U9ZcFJZDKmzKWp5uyivxFiKpmFnbbPAWMOoVZpyDl7YNd+cG2dI6SWY4UfwlGvszx
	 V6VYl5wzUcqXxJXpv8N2Aprh+xbzGX3RAM4gub8kFUO5jBBTKERbPxWWDgxQV3GuSw7ij
	 9FzeqXq/KLA8RoKgXXR7UkZ2bJb3xnZWZ1y5wYM3x4etp5KbgJuQ3cttvzDkcd5DoVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T1xbtSplXJJAfRh7EZ/mR7jReXrJnyNO+lQrBuE8Szs=;
	b=ruJP9IiPRpQ7Y9UUMPLN/R7YtWiFoKqneWuJNdDPxg/De7lsLMOh4B9yhF1MHNCSrxtl
	 /b5uwYnvmnlZ17yZIswvtXHzBtuSiUDgfhun3ILlid3vftgR/W0WABdfl4tPsn5WyJPS0
	 duRHs+z/5D/C8zVctT/oVpRBtfJsJ05BWDQVcgDALOpRTMOlOOj2w7zPhiuWLWTdazAZw
	 csxgkp4YV9iYnbcEWcxPXtM15kZDNfUUG3SFLlGUXcNnsTE02e5MwIUgHDBuqwIOcMNfk
	 PVRJulj9PwCI0k8TrRxeKJE/FfiOcuc6Lz87GNFbDNONQvV9eOWV/Omh2XrTHDkVg7w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901275;
	bh=T1xbtSplXJJAfRh7EZ/mR7jReXrJnyNO+lQrBuE8Szs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dYMqlty9SmGa3wF38MCCANK/XZJWb2UD33Cf+R8Jy48toqvr+stlAayTqhQsC4zzt
	 adARq0B7rdKOOp7bj5yPS9BmVsZ9v+LZd0k9qLSGkH8nhfqt0wuGQWDKDUfOuXzlxA
	 JELEWe3YxC3KeuyJ9GTPXjSmaaHlwMhQE+53eGDA5vWjf9hmH6JUeos5ssxdyU/Uj5
	 /C824lJL1P+XMGdGrUqDrEezf44IN52tKZZMbF9KyXs4xNyRyoNUFAkkPV2wLysh5q
	 GsWyhoKEnL1WnnyWuQCugBMnT/tTu/kqYxdOt+NvhRmHjSTG7qDseHlpnpTy7nyp20
	 WhDJIkeAIGbfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 80A6240C54;
	Thu, 10 Dec 2026 11:14:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 17408778
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02E1F40071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QEVyoCiigB43 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:14:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4280740607
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.12
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=192.198.163.12;
 helo=mgamail.intel.com; envelope-from=martyna.szapar-mudlaw@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=S/0VG2vZ
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4280740607
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:14:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901275; x=1828437275;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=T1xbtSplXJJAfRh7EZ/mR7jReXrJnyNO+lQrBuE8Szs=;
 b=S/0VG2vZXWCPgtJGMUdFxjeagZiPy+zHVZmZDgI7ZZMRlJwA30q01cns
 3WCInhRuHqHxjd+veSbQ+WBwn/nmg4RSLAJ72RIZZzkXh2+olg/KTz+qu
 9uu9o4dm8linnKx//EKSVXU2hw/p3XYHR12UZM2LBPGSjJCgaeVgAf/dz
 zu7RoLm1n+iFz5TBHlLUHcCVSSLsc75QhMShoMx6Zz9uu0Qntu1LmSLST
 uo99ydlItM7Lt9ZeEWfvZX1shUSOF9Iz5lnNrHHAiKk9GJEJi9XLfMVrR
 ViIOv3RFNhe8ZqPkIQMQaqGO6scjYfq8gLshzy3ZqyrfUFJyvigUxXyNB w==;
X-CSE-ConnectionGUID: WEHJv+fsRD+kAoRfnxHNmA==
X-CSE-MsgGUID: nyG2IYzgS5C6TKsw8DkQ+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5795522"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5795522"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:14:34 -0800
X-CSE-ConnectionGUID: 5nUo0mwATF2mDxIwHPTHxw==
X-CSE-MsgGUID: sXFuAMNtSiqSKTON8Xq0uQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15360503"
Received: from enterprise.igk.intel.com ([10.102.20.175])
 by orviesa004.jf.intel.com with ESMTP; 10 Dec 2026 03:14:33 -0800
From: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
 Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH iwl-net 1/2] ice: fix info leak of uninitialized stack memory
 to VFs on reset
Date: Thu, 10 Dec 2026 12:14:09 +0100
Message-ID: <20261210111410.213138-2-martyna.szapar-mudlaw@linux.intel.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_notify_vf_reset() and ice_vc_notify_reset() build a struct
virtchnl_pf_event on the stack and only set the event and severity
fields before sending the whole structure to the VF(s) over the mailbox.
The event_data union in between is never written, so 8 bytes of
uninitialized PF kernel stack memory are disclosed to the (possibly
untrusted) VFs on every reset notification.

Zero-initialize the structure so no stale stack data reaches the VFs.

Fixes: 007676b4ac92 ("ice: Add support for VF reset events")
Fixes: 7c710869d64e ("ice: Add handlers for VF netdevice operations")
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Martyna Szapar-Mudlaw <martyna.szapar-mudlaw@linux.intel.com>
---
 drivers/net/ethernet/intel/ice/ice_vf_lib.c    | 2 +-
 drivers/net/ethernet/intel/ice/virt/virtchnl.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.c b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
index b91eec0adf51..67d2910b1950 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.c
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.c
@@ -843,7 +843,7 @@ void ice_reset_all_vfs(struct ice_pf *pf)
 static void ice_notify_vf_reset(struct ice_vf *vf)
 {
 	struct ice_hw *hw = &vf->pf->hw;
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	/* Bail out if VF is in disabled state, neither initialized, nor active
 	 * state - otherwise proceed with notifications
diff --git a/drivers/net/ethernet/intel/ice/virt/virtchnl.c b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
index 76f0b4d85dc9..4715618d5035 100644
--- a/drivers/net/ethernet/intel/ice/virt/virtchnl.c
+++ b/drivers/net/ethernet/intel/ice/virt/virtchnl.c
@@ -120,7 +120,7 @@ void ice_vc_notify_link_state(struct ice_pf *pf)
  */
 void ice_vc_notify_reset(struct ice_pf *pf)
 {
-	struct virtchnl_pf_event pfe;
+	struct virtchnl_pf_event pfe = {};
 
 	if (!ice_has_vfs(pf))
 		return;
-- 
2.47.0

