Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEA7606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 06:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7Zr2yS/O;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UffI9zh7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED27F80E9B;
	Wed,  2 Dec 2026 06:57:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oHgo0k-pNdlV; Wed,  2 Dec 2026 06:57:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 535D780F1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796194666;
	b=R22oXAvc4D36oRj3TGv7RE30tXH1Bm4cL+LiqE/qoIllVOyFyoAwqIBjFdda9LhGlcnV
	 jPpJUrBwMlykNd4U1RkNfeNIILDCaYRFvTKVksaJ87DAQ2cpInqYPJZWO5H1H2ekywCO8
	 kL93R+BLLErZ6Al9ostMYoV/ZgYGhuWUtbEw90IrEk9EMyBBDZVWnFqavGYjEQiGDamCo
	 vcm/+C063YXtCFuK6dDf8ysr1it7bN3QACg70VHBdnzsOi6ragX0D304f/a18HqURmIRR
	 /n3aY5k8rrbiqlJznrPbSi3ISfBIQqnyEm1IXAFre9H50h3gCWVIHcvV3aLJ17KbL/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796194666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Qs9xP5L2zFMKdelulcQy4FiUGmLE4F9b9BUZIHjcYiA=;
	b=efXK3MKCGK46Yb9X1W1yexPYZ5dWl3ilYqKZFL1TR66SWfcobK0lRsAWKSfC/VIIflBV
	 Z8H66NTJ4jeM/S6ZkOklUvD73FlP0efGtA/NlcC0rq+CmjHFh5vC0dpcSetDK8Lx0YiRU
	 vIETqw8W+jNzg9a88UlbMov0+PgZCh25gbAc7vfuWmc0R0Jvgwz7TyznzQYeUV3pmAm0K
	 moDf6/KQNcqBQ+v/XUfR756SGOKqbO8hb0m2wXscMACOm2dVZhEz5vwU2tpByWJVhTAkI
	 xXhseVps2m+dz9CkhdCJHDnQAKep27DFZ/ZSiRRx6hH1X5OfnODEStTZ/d9bvQmR5tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UffI9zh7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796194666;
	bh=Qs9xP5L2zFMKdelulcQy4FiUGmLE4F9b9BUZIHjcYiA=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7Zr2yS/OWQST4f0AJ15tdfvvCsK24FzLXKX4GPVtG9H+7IwtOXmK61P+UAxvqjkrW
	 mMtoVG/pgO1PZwfDMLiR0e5ccqhupoaiTs0mAa8mvJ2n+nhuBEpYiTWnLnmf/L0oio
	 YbQzzFYn2e7LwqB9DwD0zc/AXsI8rpmgWOvqntznp7pYVIS+hfwe4xRTvDZxw7Lj4U
	 qTjdS5JAbyvr4YeqWLmqDhMUOVHWxW8let5FRBy2Iw7rktUnONxFZBAaE/stL6HFak
	 nWMKG000z9tjzem2H/Bubby4f8iEvrcXegzqByjVB1HH9BiqyV2bE5X0pG6aiPJ52d
	 I+PldXZU0bSrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 535D780F1B;
	Wed,  2 Dec 2026 06:57:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 335C731A8
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2235080BD4
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 95TqsgavWauy for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 06:57:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93EF680EDC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::446"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::446; helo=mail-pf1-x446.google.com;
 envelope-from=3zsepawykd4cv5yt95rzzrwp.nzxty4pw-7t2po-wlywt343.z35z3w.z2r@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=UffI9zh7
Received: from mail-pf1-x446.google.com (mail-pf1-x446.google.com
 [IPv6:2607:f8b0:4864:20::446])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93EF680EDC
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 06:57:42 +0000 (UTC)
Received: by mail-pf1-x446.google.com with SMTP id
 d2e1a72fcca58-8b691cf0eeaso15050464b3a.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 01 Dec 2026 22:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796194662; x=1796799462; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Qs9xP5L2zFMKdelulcQy4FiUGmLE4F9b9BUZIHjcYiA=;
 b=UffI9zh7s9omMn7hZkjKUOEHqcGvupvlrX3EhPEaZMQlwWMSNjfcnMDJZVmJ5RbbGT
 dGnz18sTBQMCuJ2YPcgWhsN6FEHG2TSeZzX2yBLIwbveTN3D86PNq5CulN7dOKeLCkJs
 XFCD1BcLfB7JFzvYKgQ+sho6wCQbv8xC4DWuDIgua7gtJnxpEInGiIu1JgYZbe6PmmeW
 /SIr3DAr1yeyugqL6LO7G+b+X1yRtNbf4V/RchMSKrlXokaeqPNbJK65ABzigISaGeD+
 yj6mStxD59IP5MzAzcNAlTZFKFZZdWL8ZzBdXp0IojmWPOcNFIDRAGa3M+XMFPvcsuoA
 RfuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796194662; x=1796799462;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Qs9xP5L2zFMKdelulcQy4FiUGmLE4F9b9BUZIHjcYiA=;
 b=chBME5+nvthxgz0EdJLvdWrfNsM6uHfSDBHHPxKI4Uhyd5wfTZhfxsd80+2b68sDw1
 RmFfRZ+P+0/4t1sNfKido9EMaG9c3eRU+3W3o8q9TC4wLiZeVqslXoGAcepKHm9jrU64
 2SGiLU0SyYlURtcQMT5R4cU/mhqRsb/ILqngGRHtBUemihD//lEiQqB/aHtdFurgAEcq
 NXC7Kw6PH+s9qmopnXPHIKIsL9XYumsxL2mzM5FKCALIcVFuN7pS9CGu3b2weNTgCPgc
 +sF8iCFg7dTdT0pNWI0z4J9mUz3SiNLJxg5wgCxyYWTLCye9DvwsnUHygvAWYogSmgSM
 qHOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFvshqQgUCC0Wd9Jfzsra8SSDnVGboNm0vjESozkcmPvmiPDjQXldG2+j0NsNoqanTBso4LLRJ3+XMCRgw3Tuw=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/K+WsXv/0ZhrsPJ9mRrbwFoo2U51RFz7S4Os19lFZgrlwI28Mr
 BkLEP+CKdP0cm3tEF5AeaoF9qmEWNUx/qgg2yKsYbZzGu3FZ9fC76sKLLvXi7SPwfQNYkBDujDn
 ChOszcw==
X-Received: from pfdu11-n2.prod.google.com
 ([2002:a05:6a00:c00b:20b0:8b6:acc9:5d6f])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:94e3:b0:88b:7278:ebf4
 with SMTP id d2e1a72fcca58-8c87bdb41dcmr41073170b3a.18.1796194662172; Tue, 01
 Dec 2026 22:57:42 -0800 (PST)
Date: Wed,  2 Dec 2026 15:57:21 +0900
In-Reply-To: <20261202065737.207610-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202065737.207610-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202065737.207610-4-kuniyu@google.com>
Subject: [PATCH v1 iwl-next 3/5] page_pool: Set dma_sync_for_cpu only under
 PP_FLAG_DMA_MAP.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
 Kuniyuki Iwashima <kuni1840@gmail.com>, intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

page_pool_init() currently sets pool->dma_sync_for_cpu to true
unconditionally even when PP_FLAG_DMA_MAP is not set, so callers
that rely on page_pool_dma_sync_netmem_for_cpu() must check
pp->dma_map or manually clear dma_sync_for_cpu.

Since syncing an unmapped page is invalid, let's set
pool->dma_sync_for_cpu to true only under PP_FLAG_DMA_MAP.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 net/core/page_pool.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index d7c88c0b67e5..4b723bf60325 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -202,7 +202,6 @@ static int page_pool_init(struct page_pool *pool,
 	memcpy(&pool->slow, &params->slow, sizeof(pool->slow));
 
 	pool->cpuid = cpuid;
-	pool->dma_sync_for_cpu = true;
 
 	/* Validate only known flags were used */
 	if (pool->slow.flags & ~PP_FLAG_ALL)
@@ -221,6 +220,7 @@ static int page_pool_init(struct page_pool *pool,
 			return -EINVAL;
 
 		pool->dma_map = true;
+		pool->dma_sync_for_cpu = true;
 	}
 
 	if (pool->slow.flags & PP_FLAG_DMA_SYNC_DEV) {
-- 
2.56.1.911.g883d8bcb20-goog

