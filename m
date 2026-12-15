Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 952F0606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=hNj8M1ut;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMotT5r5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7553D60DA2;
	Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8iOfKtn1VFnY; Tue, 15 Dec 2026 19:15:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E057B60DA3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797362141;
	b=H2txcPCoh/Kh47MNYwaP4upTdWCr4ns7qlN7HGxxGqeZJfBEQTs+u4OkD22lBVnuFufC
	 gUR7qEP2BZWaIp7tK3z+D4pSdEL5J0XyCgyibkQBrhjUG04SyPMQzioVkRoB5Y3U2d8xd
	 13MsDal3H/Ua2hfJbagq7DWTXzQSBLpZleAVAp/4JGA7pSu7WFB8KAVWCrM0b5GFsh5Vn
	 VX1xp1KJyqwVE4pw7Y78uKeW3oUOepjG355ujdc3itPp/sSoC9fZplnubdazr1ucU60II
	 0CavTmruDMbfJ7HKVa9gX0HDfXtFZOSoy+hhE6crdlkZmq1MHQFz4CtfP2OLijUqI8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797362141;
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
	bh=8E/vdjIivkIJCeLu0sbpMz7eIojyvtnbfRQ/29UjM00=;
	b=XORYuZR/qEIdpnLp9wGcgQ6XY2QVSGeC0ZflFMN0pVzY26AxUw86Z3zEt9jYZSIUmUgS
	 qGmbFiSprypqe8ckPbFmpUcU8SJKowweOgHBA15e+oA0kWykxTCdZv6OR3tUfbldhy2Rs
	 YAhrYYYE7kBHMQexA7yv6R1KhndMiyj4Uufldf0IizS9lXpNmY6RdgznVyTJRYd1MnKYD
	 HI40c0wuxGPgwYt/hx4niUP3BX2AvqKsgiqquKpzeTnpdwadB8u7Luvl3ud8waiD+J+N2
	 ZztOmmCkFxJNsUeG1iTRNZvMSpU0sxyjvCiTZ2GA4Ac3KZyOZNg8QMhq2k/W1Q/s93A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lMotT5r5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797362140;
	bh=8E/vdjIivkIJCeLu0sbpMz7eIojyvtnbfRQ/29UjM00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hNj8M1utV1vJxdrh8ZgBA4bBm+jlGs0oRTE3tEI46PqAmJS71qlx79ZX5e1yJ0PGi
	 VlrLJ+yVSR4YEWclFFKX2cW8XQIelPUoeVJQczqSBPTLOPA5J5kSi+gJdbZ67wKtz5
	 cR1AsF+2VXyD97QY38ad7Nm85X1kRUeARRIJI8cV9z0a6HbZi1yhQL+6AuxgOZFL0g
	 HrSYooPSm18YzKDRDeHk+ZOdFewBE1O0BYc3oQKlipxnBMowgsa4v6H1YYNWKf6FFC
	 leyktGNHKxcL3QzHCCs5Fd9xwGNOkZG1bsZ70/Vf2QX5QdcXo64xn3ws0lmSJ0t33A
	 W0f5+xwi3v/XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E057B60DA3;
	Tue, 15 Dec 2026 19:15:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C02381BF
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AECB460B10
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ol4A9JopwMnE for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 19:15:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0A5B60DB9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=198.175.65.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=198.175.65.15;
 helo=mgamail.intel.com; envelope-from=marcin.szycik@linux.intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=linux.intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=lMotT5r5
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0A5B60DB9
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 19:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362138; x=1828898138;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8E/vdjIivkIJCeLu0sbpMz7eIojyvtnbfRQ/29UjM00=;
 b=lMotT5r56BS1h7/ydOh19fpcIjQx+EMaVzO1ohj7AyGtH79WDw1ytcFB
 XnpcKqFqBY8xX7/b2a16zJxDgKGc4SBk3EZ4lQaw9Sl3RjvUYGqAxlz0I
 oP0zppDclZMYajEGEa+NdkHgaP1ptmRlioT4EuLsqsx0yNcHMc+C0pMNn
 LriNE8iDjGC5OK7ohvvwb3A/TvQkzlFWY7ScRl4vsBBMJI6YZ5NJoSCSC
 gVvKYfY8y4CQCBTRHKrT2JX6GB65If/VPJpgLl0snVWb1NXWL+eKUFIkT
 JUmPEK8mZ419oYutsKYKgvLXn5XUaFNhVZEsxzWFHtikAb81U7VVSmzFo w==;
X-CSE-ConnectionGUID: osv9SeiGQ+OQEN+gd/Bsdw==
X-CSE-MsgGUID: rBbf+wMaTCiWu2vAWqrSXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6445654"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6445654"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:15:38 -0800
X-CSE-ConnectionGUID: uKBXOASIR+SdUaI1t/+ggA==
X-CSE-MsgGUID: I5RMSivnTmmcsGGU8LCwNQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="17319076"
Received: from irvmail002.ir.intel.com ([10.43.11.120])
 by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 11:15:36 -0800
Received: from mystra-4.igk.intel.com (mystra-4.igk.intel.com [10.123.220.40])
 by irvmail002.ir.intel.com (Postfix) with ESMTP id 684FF32EB4;
 Tue, 15 Dec 2026 19:15:35 +0000 (GMT)
From: Marcin Szycik <marcin.szycik@linux.intel.com>
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, Marcin Szycik <marcin.szycik@linux.intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Rinitha S <sx.rinitha@intel.com>
Subject: [PATCH iwl-next v6 07/13] Revert "ice: remove unused ice_flow_entry
 fields"
Date: Tue, 15 Dec 2026 20:15:23 +0100
Message-ID: <20261215191529.23032-8-marcin.szycik@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
References: <20261215191529.23032-1-marcin.szycik@linux.intel.com>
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index 57e5f1941f2a..cd7b9f3eb232 100644
--- a/drivers/net/ethernet/intel/ice/ice_flow.c
+++ b/drivers/net/ethernet/intel/ice/ice_flow.c
@@ -1588,6 +1588,7 @@ ice_flow_rem_entry_sync(struct ice_hw *hw, enum ice_block __always_unused blk,
 
 	list_del(&entry->l_entry);
 
+	devm_kfree(ice_hw_to_dev(hw), entry->entry);
 	devm_kfree(ice_hw_to_dev(hw), entry);
 
 	return 0;
@@ -2045,8 +2046,10 @@ ice_flow_add_entry(struct ice_hw *hw, enum ice_block blk, u64 prof_id,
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
index 0d7e1851154f..d74d11631fd5 100644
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

