Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F150C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9YxaMxTr;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ju7aZy15
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D2DB382319;
	Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bW0kwKn55u05; Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 071E282320
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797602421;
	b=mtb4oEVJiEnHA6KWa0R8DA35IAWf+9p7fKDhJhYFjUqAivqNUSkfO9qpHs4Vy8io3Wda
	 OfoBO9rZF1BWz5EhSVyexa9y4is2xcEPXSYr30HzHCofIs3K9onufQ24pXJuSjFSI6VtM
	 msO5VcCCJnoHVaRkH5nTeVC05YPqTWrDRwHYsdiJt/5894a3LorPEArNwezZWLZlDNWQZ
	 Ne1aOD91j62T0YHdN9emUZCnZs8LJqDt3rErLMAQ7GP4GHJKE2SVokD2PieI9+P0+8rKn
	 N0tE09xMrpedEn8XSogTwcKoAIcYXhCtCemx3lkRoAX3/c/3yeA/THEe9h/ar6U5zHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797602421;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1LoHEgt569UjoA5I3em9zwDa73tYfT3DFYphQLVZsgY=;
	b=pAhnfEeoOO+P0MZj/uhMPLbqOxNTPnoSTQf1iurgCspKRgRiTdJ3fLl4qt69EFTQvhV2
	 o359kArmGcu3AGB5GlkedUYnu5shkzbfMECHlDpOmiUmNR5ZTMUB4HIEv26OazxaPXTr5
	 QSM+HpGmsBMK6ZZjSeX7XpZuU9FufH4uLbj+3012HIGR9VP8zYmkb4nH1gslyyv36hTLg
	 ShGFahyckbdVSzXLY3cHZoKQjjid9w+Tn0siWEP9lY8WZyq/66FlTigVZjqvTRUqPe+7g
	 +z8sxE19fthi20EMa/GwgRcjtXQ2ZCf9xm3fQLj1MGJfznHTGygmx4xgZXNtEJeiGyQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797602421;
	bh=1LoHEgt569UjoA5I3em9zwDa73tYfT3DFYphQLVZsgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9YxaMxTrs7qTklHsPr3Qe7/zRTuxW10HXmPLOgXT5uQfv7kiCi023OZQm5CVIy2ep
	 p2l62RqR+GPcz29hlhjdCDO6cJ+mnD0jh94NKmmrUw6X70luQG3BZrUlz/KGt1xPwr
	 uXFuedZ2Jk7x18oWIE1SJHM1y4mLg6loDkhSknTMwaOV+9BNo7Ljx2ZsA2T4hRSSlS
	 +YQtWJjfm1qocSAKxE6P3Zh0a9DJOP3zco6unZvBzIy+ukII4GBdyCr5Lqo1k2KSQy
	 EyuvkT2P0j/lA/6wKR4M8L8VPfFaRqBMvGnD4TskyFLxOZ0/daSgripMQA7Eip9D76
	 bzcs85otjJyMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 071E282320;
	Fri, 18 Dec 2026 14:00:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E34D475
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8FC4D41046
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a98VywOwhu1D for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:00:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98B1D41011
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=198.175.65.13
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.13;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256
 header.s=Intel header.b=Ju7aZy15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98B1D41011
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:00:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797602414; x=1829138414;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=1LoHEgt569UjoA5I3em9zwDa73tYfT3DFYphQLVZsgY=;
 b=Ju7aZy15x0nASMMCo21tN+eJ5SLU47FEPy7WviLtW2YPuEgevdDLXJtG
 cpfVX2akAXZNE3PVr7cewmsKYZKbDyvvrOrMLpxR2RKH+M1/c8k1usyLc
 Kez80G2KRWyk4lT1kh5EzA8sqGPV+u+n3bqdB+6LZceWQfU//Q0XYeSWq
 CtrLrtkzK7Ea0Xa1AMbKooZByMl1iNr9FR+Q7MIEcmV9M6geUcqQxhDWx
 a8EfnfDbm0j1j5zbe9UosedB/vzBgsiTiSEOg17CfBz7boIyem9WQrI2y
 Z3ZGspSDQdnO+Bpi0zUwb5Bb7/bgBm5uj2tDypg6T+/Rn2j7meN8nBCEv A==;
X-CSE-ConnectionGUID: xocndnvqSWejw+1Ca+wAkg==
X-CSE-MsgGUID: /8Og5qZbRoKoUmW+idIiyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6680411"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680411"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:00:13 -0800
X-CSE-ConnectionGUID: pzLlQpntS92ZpK4rA3FZNw==
X-CSE-MsgGUID: PoFzHUCKSKWpkMxCSCcTtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18509972"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa006.fm.intel.com with ESMTP; 18 Dec 2026 06:00:11 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id DD066312C5;
 Fri, 18 Dec 2026 14:00:09 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Rinitha S <sx.rinitha@intel.com>
Subject: [PATCH iwl-next v7 07/13] Revert "ice: remove unused ice_flow_entry
 fields"
Date: Fri, 18 Dec 2026 15:00:14 +0100
Message-ID: <20261218140021.20529-8-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
References: <20261218140021.20529-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 4cd7bc7144ec2c0bb27208c3bb1f153dfd44b1c7.
These fields will be needed in the following commits.

Signed-off-by: Marcin Szycik <marcin.szycik@linux.intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Tested-by: Rinitha S <sx.rinitha@intel.com> (A Contingent worker at Intel)
---
 drivers/net/ethernet/intel/ice/ice_flow.c | 5 ++++-
 drivers/net/ethernet/intel/ice/ice_flow.h | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_flow.c b/drivers/net/ethernet/intel/ice/ice_flow.c
index 91cce9e14b0a..9047860f1be0 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1535,6 +1535,7 @@ ice_flow_rem_entry_sync(struct ice_hw *hw, enum ice_block __always_unused blk,
 
 	list_del(&entry->l_entry);
 
+	devm_kfree(ice_hw_to_dev(hw), entry->entry);
 	devm_kfree(ice_hw_to_dev(hw), entry);
 
 	return 0;
@@ -1992,8 +1993,10 @@ ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
 	*entry_h = ICE_FLOW_ENTRY_HNDL(e);
 
 out:
-	if (status)
+	if (status && e) {
+		devm_kfree(ice_hw_to_dev(hw), e->entry);
 		devm_kfree(ice_hw_to_dev(hw), e);
+	}
 
 	return status;
 }
diff --git a/drivers/net/ethernet/intel/ice/ice_flow.h b/drivers/net/ethernet/intel/ice/ice_flow.h
index 560e4487aa36..725480f08fc6 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.h
+++ b/drivers/net/ethernet/intel/ice/ice_flow.h
@@ -458,8 +458,11 @@ struct ice_flow_entry {
 
 	u64 id;
 	struct ice_flow_prof *prof;
+	/* Flow entry's content */
+	void *entry;
 	enum ice_flow_priority priority;
 	u16 vsi_handle;
+	u16 entry_sz;
 };
 
 #define ICE_FLOW_ENTRY_HNDL(e)	((u64)(uintptr_t)e)
-- 
2.56.1

