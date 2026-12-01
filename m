Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 736E6606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=PEjCJxIq;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZxEedbn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 534B481E5A;
	Tue,  1 Dec 2026 23:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FFOTmsTwgjW4; Tue,  1 Dec 2026 23:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B092B80F66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169508;
	b=IdvTfKbeC8u0kSEWBx0z87VfntDczADoIt5F4V0jmrvslA24sddHYDuggn+c7jQ7OfBH
	 r/zTaFQ0m0ZnYTByWN1V5qQGiDkG/JlhPQS4FWEWurCLLfTjqTnaSa5vg2q/66V6jDdKZ
	 MMVraT7PWdk1aX7iDkOY+NLfyY5h+OQ1OOm0lW2jC3lqIDI618aztww5JYTJvFAUflejH
	 gNwVpdd5cB7HNk3RfCBdeYnPaAs2Nwu5F8uGwqJdZMQy6Qo5s0RhP74LBOM3UkADQmx+A
	 KvROzj3VJ0H/8syQehDuhUEznECMOgW1pP7HcoIeWXlspcR3Lct7yKQFJbd9UPJCFYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169508;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J+IO+Lzg3GpO8XzT21rfkS8qO0HJwbGd2FlBTVCDe2c=;
	b=SklAJMgwQJd1YkRf1FhV1zWP+S4lJfOVLYYgkN+2terD5xOlewKJYp5HdCLEvLrNa6Zn
	 so7l/u3PqYKhV5+2XjfIXkcEEDbyQ3iM0oqYIQTSXE0zUywvo6E353rW5HKIrTDIzO/Sq
	 kieiaPwAXriAeLXsT3zf0mKNNoN/aLKV1a1Y/m0e9k1PIiGh6p10VZ4P2zdO2Q0OpHNWj
	 cnhEsvJbBfoe5pc+/kyg9gDD12aiEcEOfmrMrFffRW8A82wbWcU4RuKa4NK8Poq/iwnd7
	 7AfJJf56i7S9RzGGfvtB3Iw8gjNvLo2r9Ku7W+bB5lxIrZ/eua/PllYeIMAnaWGYG4Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HZxEedbn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169508;
	bh=J+IO+Lzg3GpO8XzT21rfkS8qO0HJwbGd2FlBTVCDe2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PEjCJxIqMJnkpbfXyAYWYKj/v8wKMF34fkLO+XVjI/B7MiWhIyKG6OqDOpvDeSMmb
	 mD9k7kph8TwqxfUVbFvNd02JJJWGPnCvo5TutloZpeOxPCwQ2bli7a5RJFhMMivbTX
	 qCHsE49KlHD+TJaJD2CVHLNz0r1uNmerXDwHYmkC8ZIaCnzMCeNEqIA8FbUhY8xJ4o
	 w9GkkVtWxk9mVboM7ujSLg4mZU5XsDK7P+2redALTmb7irkJOa5aRJbNThU8GvQKUH
	 rygX3vtQ8MTeVUNnetDloS12vPLDlH+VZ8xVlkpZ5shbMK3vkvrpEYez80+BWhy3/P
	 +Ds8Jocd92L0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B092B80F66;
	Tue,  1 Dec 2026 23:58:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4868C325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3B01B81E54
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S7psdTbySjXb for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 805C980F20
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=HZxEedbn
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 805C980F20
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169506; x=1827705506;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=J+IO+Lzg3GpO8XzT21rfkS8qO0HJwbGd2FlBTVCDe2c=;
 b=HZxEedbn5ppjNhxJSHt/pwZrU4vMQUZ5bFfplGjeshZwGk1Ad8osHjKQ
 Q3vceqPYLLBL0a9uwn61aH/VPzeY5rVSRnuKaSgxmrPzaFGChNFLy7tNh
 TRwI7WQmRyvDcgmr7YL+Gilpia3zi85qjpR1OtH/aJ+sx0SuTjCjNzhqD
 AGif3KjNY+0tueaEpCvM3GvVmFojqTt7cAYdPY2P3P6MIwLR+G/rklUWb
 5il16ML+h55sVDc101vOxHSMIeXWFrfuNOhCqoHsSra/WnMT5aRsEDBNc
 zESlj7qK/ntERxq3skPnIDQQtPqNRhUllTMrXZIdSV0xGHe1+VMZ7JikB A==;
X-CSE-ConnectionGUID: fyjnECqSRt6LHXrIUn4rsg==
X-CSE-MsgGUID: ptApJH1EQlaaYik2FDsRVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068567"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068567"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: YVpcT3kmSr2sc/tRi8bYaA==
X-CSE-MsgGUID: GzgUaag5QjWDXsyq2klrew==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540906"
Received: from orcnseosdtjek.amr.corp.intel.com ([10.166.28.128])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
From: Jacob Keller <jacob.e.keller@intel.com>
To: Intel Wired LAN <intel-wired-lan@lists.osuosl.org>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Przemyslaw Korba <przemyslaw.korba@intel.com>,
 Grzegorz Nitka <grzegorz.nitka@intel.com>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Maciej Machnikowski <maciej.machnikowski@intel.com>
Cc: Jacob Keller <jacob.e.keller@intel.com>
Subject: [PATCH iwl-next 4/7] squash! ice: Clear the control PF pointer when
 the control PF is removed
Date: Tue,  1 Dec 2026 15:57:50 -0800
Message-ID: <20261201235753.553929-5-jacob.e.keller@intel.com>
X-Mailer: git-send-email 2.56.1.663.g77904e546de3
In-Reply-To: <20261201235753.553929-1-jacob.e.keller@intel.com>
References: <20261201235753.553929-1-jacob.e.keller@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_NONE,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the build failure for commit 375c1eeddeb1 ("ice: Clear the control PF
pointer when the control PF is removed"), and additionally squash the
changes from commit 5a3a715852d8 ("ice: Release control PF lock before RCU
wait") in since there is little benefit in keeping it separate

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index d45270e76219..d132a9ac787b 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -3318,16 +3318,21 @@ static void ice_ptp_setup_adapter(struct ice_pf *pf)
 
 static void ice_ptp_cleanup_adapter(struct ice_pf *pf)
 {
-	guard(rwsem_write)(&pf->adapter->ctrl_pf_lock);
+	bool synchronize = false;
 
-	/* Zero out adapter->ctrl_pf pointer when the ctrl_pf itself
-	 * is being removed to prevent any secondary PFs from accessing
-	 * it after it is deleted.
-	 */
-	if (ice_get_ctrl_pf(pf) == pf) {
-		rcu_assign_pointer(pf->adapter->ctrl_pf, NULL);
-		synchronize_rcu();
+	scoped_guard(mutex, &pf->adapter->ptp_lock) {
+		/* Zero out adapter->ctrl_pf pointer when the ctrl_pf itself
+		 * is being removed to prevent any secondary PFs from accessing
+		 * it after it is deleted.
+		 */
+		if (ice_get_ctrl_pf(pf) == pf) {
+			rcu_assign_pointer(pf->adapter->ctrl_pf, NULL);
+			synchronize = true;
+		}
 	}
+
+	if (synchronize)
+		synchronize_srcu(&pf->adapter->srcu);
 }
 
 static int ice_ptp_setup_pf(struct ice_pf *pf)
-- 
2.56.1.663.g77904e546de3

