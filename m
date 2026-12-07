Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E4F606A330
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=9KNiqOXQ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ec9+d+4V
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 62D7980CA2;
	Mon,  7 Dec 2026 09:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kjHxL-EDg1vv; Mon,  7 Dec 2026 09:07:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDB3380C4E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796634477;
	b=DxviMoZ2kgjXLXm+43wFue6CD5xg9LZ2LUbVsc3EeFJ861WWH49OgYi6EGoJ49BMtwa9
	 DyyUIS6InMxjhuiUs3RMZ3t5DawvK9oHFbjFjVaqEbFAIki8fxrg4AU0wUR04pUt6LJAj
	 UKImLVs8cWkBqsTpi1QR0YGEtxvuUvH2/MGHhIhoepY6Lpe+asNd49yds34N0Co4Ed/Xx
	 lo1Bsi4TS/2wE7xia5ZDBRVB0S4+PAs/n0G1UtCsgkoQUe2/e927HxBdrJ2tH/r9Ro03m
	 Elc1WC8LBFQqlHFLblRlOxEjOxipk75qVt4LSeIE/Ri28E/w19Sz86Y/Ugw64oljtMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796634477;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
	b=Uixnj9488nYTbMpM/jDmBkomNroyOQdSGSjgIHLXlZMOqfyj/1Vk+92py56cvWkdAaHT
	 Uy1e9KhEvw0cDQjq50XOEwve+KDFfiYDqzZwc+S27GP3+nN2fYX3AIlxwnvnoTmoYDFu1
	 zOQRbx3vUXxR3YD5Ofc5DfyWdZwI8uwfjkfPvAnIjWbG2DM9YiTai7xHA4bJ1uoZWDxoI
	 yrOdP86b9w53ITJtwYLgcoyKECpFj/kwTW4/UVdm5OB0ICE7ODRFieRd3ggRlzir49eb6
	 zmp5tBBX6or0DChMNsTZaNkB7uwedEyxcor2NcubXwqza1116ewZ3vBvcXyP72SCxvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796634477;
	bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=9KNiqOXQAPanIm9MkVoNBad0o7Z10ZY6/ez6T3mETbK3YhOF6RKKKi6miXAnF5wWV
	 0riPXe8MEmuTaHLko3DHt55QoIWLG1khyAkZYR9uTQ6TZ0awRom136nfbBdpVDUBQT
	 dTn1Tnq/g3GRemR6PexTBydJy1XHuRPP3zI2QXNtF/Q3pWla0CIsICOC5Gr99ID10k
	 WLSOFTLbIfN2z6IIJlVKwoae+eUwY5LV4HnkTPBLs3oBYFQ596A/5jb00XUSoYGEHA
	 zy0b/M3Q8jSaL02on7h1nbY4+KRLrTza/CtECoTNgme0R714ZFkbyNIfhpI0TxzlSF
	 7MqCXPuUEA6iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDB3380C4E;
	Mon,  7 Dec 2026 09:07:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BD72E0
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0230D40085
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A2vfnQCiKVDP for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 09:07:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4E30440070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::646"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::646; helo=mail-pl1-x646.google.com;
 envelope-from=3z3cwawykdxa0a3yeaw44w1u.s42y39u1-cy7ut-1q31y898.48a481.47w@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ec9+d+4V
Received: from mail-pl1-x646.google.com (mail-pl1-x646.google.com
 [IPv6:2607:f8b0:4864:20::646])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4E30440070
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 09:07:52 +0000 (UTC)
Received: by mail-pl1-x646.google.com with SMTP id
 d9443c01a7336-2efe8f2bdc0so27047305ad.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 01:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796634472; x=1797239272; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
 b=Ec9+d+4VA1kHHue69iqDHLjAXqHuhN8SmXyBesuVbqpvDx9rZbn33WNp2jetYQ/+ce
 bdScBPQjL7//eZUsBscsJXN/9xKnHj2FSVAMljPZW22Arl/0fP7znAvdk/ww53PUR8AY
 ytDGJcjAbdB09fVCUXTnHEvxQaRs6S/N6vE6mqydvdumbwjjVH0My9EPzYb5qppFDwWe
 xEGbvFm48bdBgfdHo8g1GXrAalb652PL6yzSWWUdVUJkYjNUI63bTof9DMEiOacn8jsK
 v0+0Sc0a2C/rcf6lt/sx/QVqKQerA4Y6KI2td9KVZHDgqYBODebFnoGBT0xDJbV74U2x
 i6OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796634472; x=1797239272;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
 b=rQIX5tCMCMqYXZRG5PUp3tSNq8datHmuEcGzB0sdAvhwm1d/nZ9RzByKOGBPhu1b23
 zSDji3Mj9InmnNHG3OHyK7igNi4acPly6Bf0TJ619pbZpvFCokJtKmK7ZPirYSHXAg6r
 tAHFBWaLwdZ87GP+Hros61QuoadfZJnVfOGsPK6TkPcHu3yrxfdCYi2hWQyqdXiqhrbm
 kGfPofN1OeSnYJ3kcZ10QreW3HWS6SFe5JJxWUL/XRSsbLUVHzmhUBvN8LW8EfnksVa3
 6Gx2U6+VXfi0CWsnDbSocSPxYNNWB5GTu/W2tQUqVtI/eqpUrGAyB9suPytEdWclN4SP
 Id9Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE6MZ5UEYc33/Wb9fKOaJJ89DezkTptYjend5JqAE5BIKbGJsnOByz2JDJoPf+ENgGmL0GrKX3olOI7Zb1T83g=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE3DQGOaoobI/j0HrkEMU0oukpy3KxaP+bDYwDZMDHtq+5uR4cQ
 to3G1SrYpyjwfnKF4x6e+FABValXbHcjtJeLh5HcvVmo1F9/v/oCLmZl9LnxsOPafY5gijiv81n
 encFbWA==
X-Received: from plru3.prod.google.com ([2002:a17:902:b283:b0:2f0:2b47:1980])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2ad0:b0:2ef:d0b0:c386
 with SMTP id d9443c01a7336-2f1ba186154mr95576135ad.32.1796634471739; Mon, 07
 Dec 2026 01:07:51 -0800 (PST)
Date: Mon,  7 Dec 2026 18:07:16 +0900
In-Reply-To: <20261207090747.2862150-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207090747.2862150-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207090747.2862150-4-kuniyu@google.com>
Subject: [PATCH v3 iwl-next 3/5] netmem: Annotate data-races around pp_magic.
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Brian Vazquez <brianvv@google.com>, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

page->pp_magic shares storage with page->lru.next, which also holds
the pfmemalloc bit (BIT(1)).

During page_pool_scrub(), a reader can also call
netmem_get_dma_index() concurrently with netmem_clear_pp_magic()
and netmem_set_dma_index().

Furthermore, we will allow unmapping DMA early in page_pool while
earlier fragments of the same page may still be in flight on remote
CPUs, allowing netmem_set_dma_index() to run concurrently with
readers of pp_magic and page_is_pfmemalloc().

Let's annotate accesses to page->pp_magic and page->lru.next with
READ_ONCE() and WRITE_ONCE().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 include/linux/mm.h     | 4 ++--
 net/core/netmem_priv.h | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/mm.h b/include/linux/mm.h
index 040cff64381b..b4bcd0e389c4 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3354,7 +3354,7 @@ static inline bool page_is_pfmemalloc(const struct page *page)
 	 * pfmemalloc reserves.  Callers may simply overwrite it if
 	 * they do not need to preserve that information.
 	 */
-	return (uintptr_t)page->lru.next & BIT(1);
+	return (uintptr_t)READ_ONCE(page->lru.next) & BIT(1);
 }
 
 /*
@@ -5764,7 +5764,7 @@ int arch_lock_shadow_stack_status(struct task_struct *t, unsigned long status);
 #ifdef CONFIG_PAGE_POOL
 static inline bool page_pool_page_is_pp(const struct page *page)
 {
-	return (page->pp_magic & PP_MAGIC_MASK) == PP_SIGNATURE;
+	return (READ_ONCE(page->pp_magic) & PP_MAGIC_MASK) == PP_SIGNATURE;
 }
 #else
 static inline bool page_pool_page_is_pp(const struct page *page)
diff --git a/net/core/netmem_priv.h b/net/core/netmem_priv.h
index 23175cb2bd86..7bf216b85eec 100644
--- a/net/core/netmem_priv.h
+++ b/net/core/netmem_priv.h
@@ -5,7 +5,7 @@
 
 static inline unsigned long netmem_get_pp_magic(netmem_ref netmem)
 {
-	return netmem_to_nmdesc(netmem)->pp_magic & ~PP_DMA_INDEX_MASK;
+	return READ_ONCE(netmem_to_nmdesc(netmem)->pp_magic) & ~PP_DMA_INDEX_MASK;
 }
 
 static inline void netmem_or_pp_magic(netmem_ref netmem, unsigned long pp_magic)
@@ -17,7 +17,7 @@ static inline void netmem_clear_pp_magic(netmem_ref netmem)
 {
 	WARN_ON_ONCE(netmem_to_nmdesc(netmem)->pp_magic & PP_DMA_INDEX_MASK);
 
-	netmem_to_nmdesc(netmem)->pp_magic = 0;
+	WRITE_ONCE(netmem_to_nmdesc(netmem)->pp_magic, 0);
 }
 
 static inline bool netmem_is_pp(netmem_ref netmem)
@@ -43,7 +43,7 @@ static inline unsigned long netmem_get_dma_index(netmem_ref netmem)
 	if (WARN_ON_ONCE(netmem_is_net_iov(netmem)))
 		return 0;
 
-	magic = netmem_to_nmdesc(netmem)->pp_magic;
+	magic = READ_ONCE(netmem_to_nmdesc(netmem)->pp_magic);
 
 	return (magic & PP_DMA_INDEX_MASK) >> PP_DMA_INDEX_SHIFT;
 }
@@ -57,6 +57,6 @@ static inline void netmem_set_dma_index(netmem_ref netmem,
 		return;
 
 	magic = netmem_get_pp_magic(netmem) | (id << PP_DMA_INDEX_SHIFT);
-	netmem_to_nmdesc(netmem)->pp_magic = magic;
+	WRITE_ONCE(netmem_to_nmdesc(netmem)->pp_magic, magic);
 }
 #endif
-- 
2.56.1.915.g69d5ec7298-goog

