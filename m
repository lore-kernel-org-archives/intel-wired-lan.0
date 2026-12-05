Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1FE606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 12:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5leKstJ4;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwwRACvz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCAA460657;
	Sat,  5 Dec 2026 12:52:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIb-Jgw0MHmh; Sat,  5 Dec 2026 12:52:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3321460658
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796475165;
	b=TQltO6l3h6y/OEHvAL2EdddKTk5f9P36SkwKBk5Q5fPpvQOFt1DBhzCirvlfy0uFDNRp
	 eCFaddwBTgYkblEOofp92qyarpIdTzK26HKcPQaUqK1LKZtcSGvsJHbOHEzF5YZFvcMva
	 9mof9OhE/ytdoqVkiQTQvdWfB3UXkLkEdpl+INBQ9+ejDAvISPxKXuVfty9VyZFd5MBIf
	 88aDo1Y1Da2G8efAoOXHQDcehWZ0W1KFYGt446mUjgkRELr57GLPuUWcaET96qkDZXYb6
	 nsGrUEu8IS4gl4yq7UTeoTi0QpDqJHkxFZfiVl+DBnOg4MA8QSepCDecRC+SXWANlfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796475165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
	b=HzBYoPgYTnm3EEMs05JWZ3PTSnKPzYvJhnKFKjgsRV9TpSn3CJMpH3x6b7Q1fLxmfRzt
	 pDT40QAyxPY9nrp9Kxyh0Vhizt/vAQO0w48LIWD5uT30GdHhnB/oOHwTeskI3RQfbOiyC
	 DyRnyNLdPQrxmfE6ZDDO4f3NCVqCsdLz1DGF+qYBCkV8LMmZLNo2Ve35EASxTrAaeNX0g
	 JMT3C5sUDvKyiaoxlYw2hDEPeCcCJmF2henacP9k8Ti6zld+Sl29ojiyBI5U0pjCnZED/
	 B0wRMqWftnnnpnziC9TRNlU7AeBI9l4BI2F1KbybJj33KXirbp/DqbGqZKGgHP+YuFA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796475165;
	bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5leKstJ4Qoml+9LZuOZFtSTfjvNYRtcwo861Ha0kZDajg6Qi7NXxDcIi6EdIdPcNl
	 sQE+POIuK0lTz4+15rwfkPyJqA4gGk98Z8FH1X50jXwfxmjx24RhXdw/5LxwJqM3sU
	 4flx5l0o2FPYqdyDtdGPTZHfCr9k49Ne+Ofukn2swVBuXIMaStiEOorxWUbBY5R0vo
	 U/WodXaDBzDYPeiVeMeZ3mau+G1AWLO5dYFJG2t2o647rZFQ/LXHrjaz4klg0SoD1s
	 m5fhqj2iWqjsU+DimdtonrX/FBM9S3XIUPwYeg3Gq38S7dZfBhGNppkzaI71bu/WnW
	 GRWmiY0PYJUUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3321460658;
	Sat,  5 Dec 2026 12:52:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 48D672BD
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:52:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3A815814B3
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:52:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p0MWSAMTgEt7 for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 12:52:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 61A278149B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::446"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::446; helo=mail-pf1-x446.google.com;
 envelope-from=3gqkuawykd9ogqjeuqckkcha.8kiejpah-sena9-h6jheopo.koqkoh.knc@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=IwwRACvz
Received: from mail-pf1-x446.google.com (mail-pf1-x446.google.com
 [IPv6:2607:f8b0:4864:20::446])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 61A278149B
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:52:42 +0000 (UTC)
Received: by mail-pf1-x446.google.com with SMTP id
 d2e1a72fcca58-8a08903566dso2118693b3a.0
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 04:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796475161; x=1797079961; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
 b=IwwRACvz+Sle0xkLh+K66RFcTid8TPqCcLR123k0DrhxagT14EAYudE5pV8KsrW11z
 Q70vezbTnsmyGxCWXtlXwct+LazMMHr2BZ2zD4pOk02pgywFffCw5bjkCX46kr1iLhJz
 l2ZvCIX+MvbkoTEJannSDSrjpROX5fZNY+qjAzGlgTjC9qES8pxIKy+ebjk068hThcQ2
 viO1fyE5NcGGDQJDaKwwJLB4cOhr0mZQtzTsOBizEGKm+HZaQezYs1+GMOZz1Cv6A3/O
 bA379H18+fIsTV9qRNWU9/gxm1vm2vcHRdF6ywxRRtdirrffO1lrsmPa+SycTL/PziIE
 jt4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796475161; x=1797079961;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XtGrf26ucHlNZ34PmqMxgCjEvguhqFoR9T6nVKlRypQ=;
 b=gQzWmojLQLLaEH3D7CrQQH8L5/fD7Ts3qJ5UHPrpEH0z4jTfVeOvcbPNIXPb3AOB6t
 GPyHylas7SL6cXfn31aySFRDmnuk2AM/We3suO7/cEuc215AaEGNZ2Y3cp424DAVOQ/A
 Zvrnucho2ZtwXZwtvEZQW0CTklLaDWkPLV1Sk5D3O1tnZWlzIo4qyFw1YxJusMC7OIPw
 IkXbamrMJLNeC1Mh5iA9r04/NgetoCPXbOZQ5UdMyctG2RaxSKjXYP2soJTKWIgWnhkD
 3xY/SRu1LhfEqeQNZaVRqsisFsvLPEz/QKlNqCiM3BrKhEqVBBospSoVbG9eYpWzL+bX
 Yftw==
X-Forwarded-Encrypted: i=1;
 AL+hErH3jh5DBalTq+TVaZwubzmVeQMES9/toMjogRhWpZ8d14VtwVszot/5H4Q83b2qh4O0kyACmivoojcKBO0IMDE=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFPb+EJZDn9UJDp5NWHXcn+RS958lmd8dP/XrJZvs+ozMZZcSF+
 9wMi6oacKNabxwlp4XppYa3UEDrc/s9NaAMnKf/km3g6Lq4gF4S+7mkcDjmCsDxuQw/0WonydqQ
 Ds55e4g==
X-Received: from pjbos11.prod.google.com ([2002:a17:90b:1ccb:b0:3b6:3258:ba79])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4cd2:b0:3ac:a6a5:5757
 with SMTP id 98e67ed59e1d1-3b5e0619676mr2938297a91.11.1796475161153; Sat, 05
 Dec 2026 04:52:41 -0800 (PST)
Date: Sat,  5 Dec 2026 21:52:21 +0900
In-Reply-To: <20261205125237.2290932-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205125237.2290932-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205125237.2290932-4-kuniyu@google.com>
Subject: [PATCH v2 iwl-next 3/5] netmem: Annotate data-races around pp_magic.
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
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

