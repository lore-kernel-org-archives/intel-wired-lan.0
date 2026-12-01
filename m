Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BC5606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CKwLmGLD;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfPn9p1G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFA878104C;
	Tue,  1 Dec 2026 15:23:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RSofjzkn55CO; Tue,  1 Dec 2026 15:23:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5058E810E8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138583;
	b=mbsZLiwugExJJukpOuWzqH2vTwBuN56Y7nhlSyLP3xSRsYGX4BsluOAiE0ysII0t5EpN
	 zPktrfpzKEKxTtMA6w06TEaA251bxDIxB73BpgA69KVUBCrS0MY8scIgp1nqdhs259I7b
	 RRuVKK1osu92j8fmfheyyE3rOa4VC1ewUoltbTIkMJrXPVlnnc8DaARNfenGx1QbLcv6F
	 GgkWJGjib3gVghLTicsC/iISzg1Zf5d/MzlGJn8eIHs6+IUgw5Dtgqv5bK5iSW0sgzPic
	 /ccfQk3ITJkxi5hm061O2CsglDGsclfUUy0CakKMnUZvcUQpTk7Q4Z6oKfIX/sJBNVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3orEm8hcqC+mVIoM7h6bcGoww5v2MdeMfH4Aev4qIU4=;
	b=gc+ZAefG19Zf4cI51jPYyV0WlpSzZV6DgU4LMlHt5pXhQPvNyLvSqtAJQWUK/l0oBJAL
	 1IE21OC+cxbBAnzqFDQEEdZlTcC8X/oQmFj+im7lfvlRaqgAO+o/hPFwjiF6fV6Mvx+Jf
	 S0L30DLqOaqPC7wf8mdanYFbgn4ZdXaU96j2C5kRHZqLM4qUtGDvpAAEcUf9x11VKsgPb
	 WVv4H3RFk3QPeYjmsG39Yaq8vI8Y/8eu5492ofGLaBXz5No3sPboBFI6wsmdrZbd4VPrX
	 WvsCmY7EVTighNspdoT5LMCRWmtdYxJ0cUGH/US9DrvqBbSWeerVQn0gFEjhQ3Py65g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796138583;
	bh=3orEm8hcqC+mVIoM7h6bcGoww5v2MdeMfH4Aev4qIU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CKwLmGLDNW+593BuP1PkfRo8nUdmp5qXBvBacgbbU40bZVsWbduwd+BJnqzog/3Pt
	 Vitq/HTZmSWgiyWo7aj8lSg7SACkNn0D1vE+/atzPWZGsxZaZRgOPIF0hmNteR7fg7
	 PLBrGjnwIVEmByE50Ak66cSDCJ69bBjgSxnS/59BLtpYvexh7qXseHyfsaX3lVQHsl
	 ACXpo/R46uffpvdGoscz+BfFvjcnAYB0WFy1shPCOpPdx2uekOlffrd8DNSNYo1U49
	 jlmrbv1+j8HTdBqbkg9rsT+uileGNT6j2Rqz58xrlDGMJ4+Mo7atGn40q8HnnJQ6FX
	 5FB64C5d3+7ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5058E810E8;
	Tue,  1 Dec 2026 15:23:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2549A0F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D865F60A5F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OU01xi2Ji764 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 281B56081A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=BfPn9p1G
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 281B56081A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796138581; x=1827674581;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=3orEm8hcqC+mVIoM7h6bcGoww5v2MdeMfH4Aev4qIU4=;
 b=BfPn9p1GmhTAgAf4vpaBGO/fXm5Kd2ayxqDn3EPHJl3YgFy70xCkuPrt
 3k4YjXRLZmdnXi+XT9jZ5tQFLtuQQPnhS/eTCXQt1tKjppKg7MLbTRY+c
 IuZZiXyW+ILyAtjCP+b1LJLVQzSneexxHhf0tkoP7xs2lx9J7twj8SaBs
 Sx42UWOjogXAt51CnKxkOHnvt9u9NzKPp2LWg7zC5kWsT8+QpLgaw3ILV
 7FHToYhYmbjB8EiuUUih5eN62/gGOAO/XPpJM6yATEmpXtsdk4Pqb4vjg
 ePzGVYLgTxqwE/iNyRB72p8ErQRK53Bn/C0T0+FEq6LuEhF+jBgVmQsHh g==;
X-CSE-ConnectionGUID: hcRoGBvXSoGOhlEu5Sf6mQ==
X-CSE-MsgGUID: lUtzIrjJQCeZ2GthtXVMOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4903193"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4903193"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:23:00 -0800
X-CSE-ConnectionGUID: E6ac9K0LTR6sjPpzjuXaUA==
X-CSE-MsgGUID: y7VCDqS8Sg+IqBJwqBFA1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13505427"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 07:22:59 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Cc: Simon Horman <horms@kernel.org>
Subject: [PATCH iwl-next v2 4/4] ixgbe: add IXGBE_ITR_ADAPTIVE_MASK_USECS
 constant
Date: Tue,  1 Dec 2026 16:22:53 +0100
Message-ID: <20261201152253.54577-5-aleksandr.loktionov@intel.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexander Duyck <alexander.h.duyck@intel.com>

ixgbe_set_itr() clears the mode flag (IXGBE_ITR_ADAPTIVE_LATENCY, bit 7)
with the open-coded complement expression ~IXGBE_ITR_ADAPTIVE_LATENCY.
This is equivalent to keeping only bits [6:0], i.e. the usecs sub-field.

Add IXGBE_ITR_ADAPTIVE_MASK_USECS = IXGBE_ITR_ADAPTIVE_LATENCY - 1 =
0x7F to name this mask explicitly and replace the open-coded AND-NOT
operation with the cleaner AND form.  The two expressions are
arithmetically identical; the change improves readability.

Signed-off-by: Alexander Duyck <alexander.h.duyck@intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe.h      | 1 +
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index 05d0049..41f4329 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -478,6 +478,7 @@ static inline unsigned int ixgbe_rx_pg_order(struct ixgbe_ring *ring)
 #define IXGBE_ITR_ADAPTIVE_MAX_USECS	84
 #define IXGBE_ITR_ADAPTIVE_LATENCY	0x80
 #define IXGBE_ITR_ADAPTIVE_BULK		0x00
+#define IXGBE_ITR_ADAPTIVE_MASK_USECS	(IXGBE_ITR_ADAPTIVE_LATENCY - 1)
 
 struct ixgbe_ring_container {
 	struct ixgbe_ring *ring;	/* pointer to linked list of rings */
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
index 3325eec..d2d8836 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_main.c
@@ -2968,7 +2968,7 @@ static void ixgbe_set_itr(struct ixgbe_q_vector *q_vector)
 	new_itr = min(q_vector->rx.itr, q_vector->tx.itr);
 
 	/* Clear latency flag if set, shift into correct position */
-	new_itr &= ~IXGBE_ITR_ADAPTIVE_LATENCY;
+	new_itr &= IXGBE_ITR_ADAPTIVE_MASK_USECS;
 	new_itr <<= 2;
 
 	if (new_itr != q_vector->itr) {
-- 
2.52.0

