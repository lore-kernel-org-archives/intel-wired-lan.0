Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76066606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dCiA3YZD;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RVYnaZ8P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4DBF2607E2;
	Tue,  1 Dec 2026 15:22:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7jcAwXaSeUYs; Tue,  1 Dec 2026 15:22:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 95340608EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796138578;
	b=IFYuEJ1seYc9ADw7iXXg4GgFvbmEEJwEwxylGwqm6segBnA6ivth4VFGNpU7AakHrQpA
	 c9o3WZ9v9EaCTEGNligM5J8mfUryN6EmX0ueEycX73onpWwmfSwqkgw/Hlx9M6dXsZtjZ
	 fuezQ2dqMgCNywhP3swp8uytm4R24ze66jjKWkJMUgjqpoTpp/Gtq20J0GEiqNav0FhI1
	 wu/MLqUWMje3EvdfQChtSpbymevlyzcgVHoNg769MJepKDJpcLJcz0pFRQL2yKTIDwYgj
	 gWR9wHv6fI7xln5XSYolxCsdzuApnI1LNGFRKlDr9GxMv9XppIm0Q0LkyCbq2qPX0hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138578;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZfJa6vUXFhelYvuHAscsrBqlWVQVgljUl/ieMPDAORI=;
	b=E9QERPT4g/oyIZkNhMAk6CMTkcyo3APrAOgIaRIPysFcrfqGxEnAhZGFNABZRqYQzf+S
	 RyeF82HYSQgaIcY85HuCGFIsHxafyTpRr1Vnple2QAGYtWw+mtwukU4E0km8vMKQIoZmb
	 2yQL0lYhJgM3CBDDR9TIg0IBsnygqyO/Wb0q3oiwtH6vE0CjJOCrLPfS2zjTyba+0wcX2
	 Ck4X/+PLbv7KH9YGtNX7is5LuZNRtd8jvLjTU6GRUvEgr5HenxjTiFUUHuFstERgddw86
	 U0x1cKBNppxHO768iVsHWE0EyApH4Lx98O9Cg+KuF+MX3hQIgGePOEq0pgrw96UlITg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796138578;
	bh=ZfJa6vUXFhelYvuHAscsrBqlWVQVgljUl/ieMPDAORI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dCiA3YZD3xp4mcWZI5Djx5gmMnXJuUUuTa9EoZqvIp25O2IwQkSRMRYrgO0gvmNuB
	 Itt2H4RhJvmx8w1prMQ6tIxayyZ1nzHFyJjBJ5IJaw4X9f8NjVMixbZuOt3yD2ao92
	 VlRnKhIp3AYqo8cnBMkyuGzz9tGK/W+mJNzDiIv3c0VlvGUQAbOE/9FKEaHI1MAu0F
	 De4/ZUqlJVuBCdjzacQPUyM9G5x5kyJj6uXrEIz2x0H7nm1FLnA7oAsgbor0vo1UHr
	 g8W+Gb0SaO8CYubnSnf/fkEUAqB0mZs35DgvroyYUWbAzh/YM6AhTDRxtPuDZczFp9
	 /GDjyhR1iiQLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95340608EB;
	Tue,  1 Dec 2026 15:22:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 15199325
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 06F374069F
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cJ3PezMQ9zU8 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:22:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6073E40669
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=192.198.163.8
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.8;
 helo=mgamail.intel.com; envelope-from=aleksandr.loktionov@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=RVYnaZ8P
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6073E40669
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796138577; x=1827674577;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ZfJa6vUXFhelYvuHAscsrBqlWVQVgljUl/ieMPDAORI=;
 b=RVYnaZ8Pne2kN1GwKPFWJMVo3KTyYxD6cHnmTpOCNXNw96V/7ZDSIvhr
 MSBi4S8Yu1OAjkvFSc/pQianXl3TuSFrocR+c0yCXzQ4smrmifKGiGMTG
 wZdu+NufGSDqdSgpNWeyUq535wPsc14r5FIan4g0QThzV2inMVpPRzzXX
 rIpO2leMlsdNpEKxe1xBitDyL3QUs+VZ/kpmRyF0SUc2DfiheHczp8AQE
 T5pfcBg5FHCgv91UfC2sVXXyEpaiVcjowxXMP7Utaokm5/40RPkcxFtPv
 vu26ZapQissosyJA5jAHGkZ2JSjMVQdYPC6+hdFDQjBV7URrQaHYR1Ixe Q==;
X-CSE-ConnectionGUID: EvlluLvJQFWFT3xxWtDrOw==
X-CSE-MsgGUID: AP9CqkdaTI+hcwM+e7U+3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4903184"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4903184"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 07:22:57 -0800
X-CSE-ConnectionGUID: x2rymaloTxW4lHlgd97HgQ==
X-CSE-MsgGUID: VDjhdEYaRUSJ43N2qjBB4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13505390"
Received: from amlin-019-225.igk.intel.com ([10.102.19.225])
 by fmviesa002.fm.intel.com with ESMTP; 01 Dec 2026 07:22:55 -0800
From: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
To: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 aleksandr.loktionov@intel.com
Cc: Simon Horman <horms@kernel.org>
Subject: [PATCH iwl-next v2 1/4] ixgbe: lower IXGBE_ITR_ADAPTIVE_MAX_USECS to
 prevent RX starvation
Date: Tue,  1 Dec 2026 16:22:50 +0100
Message-ID: <20261201152253.54577-2-aleksandr.loktionov@intel.com>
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

At the current maximum of 126 us the minimum bulk-mode interrupt rate
is ~7936 interrupts/s.  Under sustained full-line-rate bulk RX traffic
this is low enough that descriptor ring starvation can occur before the
next interrupt fires.

Lower IXGBE_ITR_ADAPTIVE_MAX_USECS from 126 to 84 us.  This raises the
minimum rate to ~11905 interrupts/s (~12K ints/s), providing enough
headroom to drain the ring before it wraps.

Signed-off-by: Alexander Duyck <alexander.h.duyck@intel.com>
Signed-off-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe.h b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
index a530439..05d0049 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe.h
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe.h
@@ -475,7 +475,7 @@ static inline unsigned int ixgbe_rx_pg_order(struct ixgbe_ring *ring)
 
 #define IXGBE_ITR_ADAPTIVE_MIN_INC	2
 #define IXGBE_ITR_ADAPTIVE_MIN_USECS	10
-#define IXGBE_ITR_ADAPTIVE_MAX_USECS	126
+#define IXGBE_ITR_ADAPTIVE_MAX_USECS	84
 #define IXGBE_ITR_ADAPTIVE_LATENCY	0x80
 #define IXGBE_ITR_ADAPTIVE_BULK		0x00
 
-- 
2.52.0

