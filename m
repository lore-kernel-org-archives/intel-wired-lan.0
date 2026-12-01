Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AA6F606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 23:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8DQsCUkE;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VkAxTJFs
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D4846089F;
	Tue,  1 Dec 2026 23:58:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LkekYcFuydoX; Tue,  1 Dec 2026 23:58:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D97DF608DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796169509;
	b=K1bauu1mVKuGzkVUwXAa+m281YZQqys9gIVmeK3XoIWp+UPHmCryBaO1ZwbGEK/gWlnG
	 TgMqZYf/CCPH4At5u5YDvB7vMBk2dEaRRvH6P1geLWsN7o8sJusuH+GopV8b5pYtjvvWN
	 he6HJHru8P7TmyLxISxi4tCnQXzNljWDa+C4b01JjHDdwuzT4cIzK4HOlbhlugJv86H+v
	 GUDpjX1/LyYuA8Iu6EJzpuzin9hTF3A6BlinApoCxWyGvUs//fWyw6s5TUM/mprAiqsd4
	 q+rEtMp42u9Vzr6hmuqFLRTZBbfSrflz5VaxSOjod/tpqYgCht+0euRBTW/REWYcgMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796169509;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=y01CPRqFW+MUTPMZ3AGKJ4M68WnoEYdDCp4IDDBcesA=;
	b=YEvKpu0esB5kLSOZKy0Az+s2VU6FNRwPWdXl1V3JtFOUOKvdbReYZx23GIBvkrf8a+UM
	 sAFgli2ak9HxYDms2TsTOXNe8PbfeFBwXC+iwwUXI9fjPDBlx4MiboahGBi5H+7bamlBA
	 NMv+YYWhg7Ilu8xQ+1A8+No6MQp4zClufB6BH5LgzV7JVm+OytnSfRkyAftkqepZQL8cJ
	 93y91rnGpwXgR0XS+so0sjt7JQbSUMrLZxD+NbS3ZTj9NCL6OXKpqZqYzmh2InSaVEqHK
	 w1QzWwBa5LxsBInFOt637otulOXdMfHJ59Imw+bFzJ/vgjlrG/KXlw2iyW+2gaNOogw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796169509;
	bh=y01CPRqFW+MUTPMZ3AGKJ4M68WnoEYdDCp4IDDBcesA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8DQsCUkEsDn9P5Y14uov2NK+LnSVRU6NuEbH1XDZVMKAGfWbOt/v2deKcHSeSVBKE
	 /EIsUH3TB16eWNv0QTIpq/T+tIhsWM//G5aEuLjdLJhWIaeDm9NsPKt1kHjKgopfFU
	 d2k5tn8wUfz6ySfFYCsrPnu6AKaFLOox4ZNLX7NYlwYMoNwQDAJfSWWmoWjDqBNPZ6
	 AkeWofp6rZhjktq+tWMlnYdsLNssEU258T3KvLappo4cfQTR1zN2MTwxOnUU+DY/oL
	 +ygJQAUC/AZkTj+loTqWtxcWPDg/7rbmAQ4Ufrg9VJGVJA5zwond46qVrZQ2LIBQ63
	 L0uQTkc5Sv67Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D97DF608DE;
	Tue,  1 Dec 2026 23:58:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 936DF325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7F0EB81E54
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mXrmPE5uGa6h for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 23:58:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE95C80F66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=198.175.65.17
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=198.175.65.17;
 helo=mgamail.intel.com; envelope-from=jacob.e.keller@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=VkAxTJFs
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CE95C80F66
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 23:58:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796169506; x=1827705506;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=y01CPRqFW+MUTPMZ3AGKJ4M68WnoEYdDCp4IDDBcesA=;
 b=VkAxTJFsYCj8MTDrE2f+r32UlgGTRouKSA3RJis3wMqOz67dh1qlFdXZ
 k8OCqC+m/Lk/xKopVvvRxUVaxR99wJc8br/ifGT8P1LhxphtqG/YKw4iL
 Bwa6+8Upx4MUCqKBDMiWjxHLr80xJAn8PW2gtkZi5CuTUIej4nLjvmRxM
 bQPdpOTJ30yUiVnSP5dPJcIx3JSGg/kRihg6kp55bYcW0HzLoqbb3AOa/
 HKoJg6i6aAMsnfK/SeYpuPtHhrT9dcmPdcS+HJIUn+gsK1tDy8sVwJpBJ
 zcc4xCES7mJXxY+g48sozjc5GvCh3ZpGkkQ+El+nn5fpLJtuqBzYniWD2 A==;
X-CSE-ConnectionGUID: rdBmJu/SQvqTnXefrk0O0w==
X-CSE-MsgGUID: UMCefomSSduCyDfY0oPPUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5068568"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5068568"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 15:58:23 -0800
X-CSE-ConnectionGUID: LRvhfH3pRHe3UMv0mIYi1w==
X-CSE-MsgGUID: sr4Peez0TOqrwTgQwfqGOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13540909"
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
Subject: [PATCH iwl-next 5/7] squash! ice: Document control PF lock ordering
Date: Tue,  1 Dec 2026 15:57:51 -0800
Message-ID: <20261201235753.553929-6-jacob.e.keller@intel.com>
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

This fixes the comment added by commit f7052944908e ("ice: Document control
PF lock ordering") now that there is a single mutex for PTP and we do not
have multiple different locks. The commit message needs to be reworded
somewhat.

Signed-off-by: Jacob Keller <jacob.e.keller@intel.com>
---
 drivers/net/ethernet/intel/ice/ice_dpll.h | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.h b/drivers/net/ethernet/intel/ice/ice_dpll.h
index 0bb1bd857ef0..7f9bdccbf082 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.h
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.h
@@ -155,23 +155,12 @@ struct ice_dpll {
  * Locking:
  *   Acquisition order (top to bottom):
  *
- *     adapter->ctrl_pf_lock (read)
+ *     adapter->ptp_lock
  *       -> txclk_notify_rwsem (read)
  *         -> pf->dplls.lock
  *           -> ctrl_pf->dplls.lock
  *           -> adapter->cgu_synce_lock
  *
- *   PTP hardware semaphore path:
- *
- *     adapter->ps_lock
- *       -> adapter->ctrl_pf_lock (read)
- *         -> PFTSYN_SEM
- *
- *   - ice_ptp_port_phy_restart() runs with adapter->ps_lock held by its
- *     caller and reaches ice_ptp_lock() via ice_start_phy_timer_eth56g()
- *     or ice_start_phy_timer_e82x(), so ctrl_pf_lock is not the outermost
- *     lock on that path. Never take adapter->ps_lock with ctrl_pf_lock
- *     held.
  *   - @lock serializes all DPLL state mutations on this PF. When the
  *     controlling PF's lock must also be taken (e.g. updating the shared
  *     tx_refclks usage map), acquire pf->dplls.lock first, then
-- 
2.56.1.663.g77904e546de3

