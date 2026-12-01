Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DD3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yGTuEybw;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RHB6NeCK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A99680F7D;
	Tue,  1 Dec 2026 15:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I_2MT119nJrA; Tue,  1 Dec 2026 15:23:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 821458104C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138582;
	b=j1n8qUlS3rbm5JPMMsFwRRfK3us/smqqNH0a71LHashSN3TkfFNteVcIKe1scZQPcOAl
	 chdTEwhPqbRiXvVPJ+jB2O5pojqhFFwe6s8B9q4PMdFHQHv4rynAqCSpoBC58KV4rhH35
	 Oe6n6WNaxhyEeasP97ndqRlkWo1i9ivpNry0p+5dcU1fCvANH/VMkv0v9tB9Eq/2/gRkn
	 29Pr/JDrGPjPO6IuAfeppZREKhgNsyy3jnm/4x1Bq0EziNAecZu//Cth404f5KhW83v5L
	 rK7zkZF5/oxpin7U+jDiyFT5JtUOmV9YHtHiVpyJd+GIf1draByApdOplDBd1aObH6Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138582;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dKImS9WZ8y3Sg4FP6w5PmIxUKmjpNq6mkhjU0iCIGVM=;
	b=jrTkGYy3qyx5fD0JMEJRexqXWCwYHxZZNrCRj+s9CSbOSNDTCISF2euTZ+A276tinkoF
	 5Kn+UNZniQuDf/XmvvY6ExfoVG+vrEFncjAt4DwnF17meqvXToe0VuzK0NdqESCWqhVbV
	 aEH0Z0ElmLBfvvZSKY3oJyQ6msVQJQXouLfPNcMEiLGrC6lwsRlzRb8yQEAkMk46gATof
	 dmPJRz5Tq6xwjnBMdUmR5+aTMJXbXwV/fFlEoLtQ/TFgIDzTv15VeoIo0wETi4Jtm+6dK
	 Dalf7tqNMwSdUrj+z15cqs33F52BXmSpx2vU7PWdmCF0D10XgxNdfkDUMFl+H7YRKbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796138582;
	bh=dKImS9WZ8y3Sg4FP6w5PmIxUKmjpNq6mkhjU0iCIGVM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yGTuEybwaa3bO55bJtazXzZCQyIxsBKHicfJ68q8u6MWfm0U+Ay7CNXtolw1nY+oC
	 CElQOilV3BOkd7iR1x/ukeyuvrUj30Az4YzmCpAYUjUAWe5nLfkEglfJC/Zw5kaVCD
	 ilMGjWh+lVtu2ZPnQ4Z/k8EZaUvZOJVCRu4okfbyOlBf4bXxUa2fAZZ4autknC0zJl
	 IJ+k5n7cJmilppUJwzyvUxu3fJNqf34ZEib4EEAiNlXp0SOZbQCD0sJT5EpaQKGtks
	 3H4RaOyEObJA7sC18cOc/PMwMjoLdKj9TdKwotfS9Ilh1X9m7vhSe4G1YMzvptizB5
	 o53Y6D4HmnSmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 821458104C;
	Tue,  1 Dec 2026 15:23:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D61C4325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 99CE0608FC
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eH4TDw_WQMU for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0A7F60A41
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=RHB6NeCK
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E0A7F60A41
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796138579; x=1827674579;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dKImS9WZ8y3Sg4FP6w5PmIxUKmjpNq6mkhjU0iCIGVM=;
 b=RHB6NeCKPRx/JIm1J6O+fKxnfyA7bVmAbVUWeUsEMvSwV+M5iBzBCCpt
 w9VKb159GAPESxcboYp0mkXmBcBdC8qX+Mi5T4M72RVjzSzqXp/XN2d9t
 10f4dt8QoT5kOZn5c1MDR5o9o52BydxD5/McdxkaFdiPpUzCr+vc7WBl9
 Ic85O9nlH63rZ3ixBC80jxcBHGAWeQTi5Fjy0WqOncc8q2NM+2cvkZh5z
 nyqM9PBM3EpYFlo1zOZcWSAxkJjyBc3xMO8xDTMJY7mA3uCJAaCP2iguU
 aeTCytgwGeewwHEmON5RD+1UIX5a6J9By1H1wc5LHwjqcyke6iRsY3KT6 w==;
X-CSE-ConnectionGUID: 8kumlZ36Sx63orIRqy+kmg==
X-CSE-MsgGUID: kuu+rPPLQhu36hNbALV5ZA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4903190"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4903190"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:22:59 -0800
X-CSE-ConnectionGUID: InKFZrx7R9CD55Fpp7xgYA==
X-CSE-MsgGUID: 8nkd16BRS2OcYCW48E0/wA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13505406"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 07:22:57 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Cc: Simon Horman <horms@kernel.org>
Subject: [PATCH iwl-next v2 3/4] ixgbe: limit ITR decrease in latency mode to
 prevent ACK overdrive
Date: Tue,  1 Dec 2026 16:22:52 +0100
Message-ID: <20261201152253.54577-4-aleksandr.loktionov@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261201152253.54577-1-aleksandr.loktionov@intel.com>
References: <20261201152253.54577-1-aleksandr.loktionov@intel.com>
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

From: Alexander Duyck <alexander.h.duyck@intel.com>

When operating in latency mode and the computed ITR is lower than the
current setting, the algorithm can reduce the interrupt rate too
aggressively in a single step.  For a TCP workload this means the ACK
stream (a latency-sensitive, low-packet-rate workload) can drive the
moderation down to very high interrupt rates, starving CPU time from the
sender side.

After the speed-based ITR calculation is complete, check whether the
result is in latency mode and would decrease below the current setting.
If so, limit the decrease to at most IXGBE_ITR_ADAPTIVE_MIN_INC (2 us)
per update.  This ensures the number of interrupts grows by no more
than 2x per adjustment step for latency-class workloads, dialling in
smoothly rather than overshooting.

Signed-off-by: Alexander Duyck <alexander.h.duyck@intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index 5b88943..3325eec 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -2891,6 +2891,17 @@ static void ixgbe_update_itr(struct ixgbe_q_vector *q_vector,
 		break;
 	}
 
+	/* In the case of a latency specific workload only allow us to
+	 * reduce the ITR by at most 2us. By doing this we should dial
+	 * in so that our number of interrupts is no more than 2x the number
+	 * of packets for the least busy workload. So for example in the case
+	 * of a TCP workload the ACK packets being received would set the
+	 * interrupt rate as they are a latency specific workload.
+	 */
+	if ((itr & IXGBE_ITR_ADAPTIVE_LATENCY) && itr < ring_container->itr)
+		itr = max_t(unsigned int, itr,
+			    ring_container->itr - IXGBE_ITR_ADAPTIVE_MIN_INC);
+
 clear_counts:
 	/* Separate mode bit (IXGBE_ITR_ADAPTIVE_LATENCY) from usec delay;
 	 * clamp delay to [MIN_USECS, MAX_USECS] before storing to prevent
-- 
2.52.0

