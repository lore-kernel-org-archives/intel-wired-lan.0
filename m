Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F43606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0Vx+trWQ;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NrZ4pAYJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1945440EAC;
	Wed, 16 Dec 2026 09:38:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WB0FSCpNxVre; Wed, 16 Dec 2026 09:38:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 91A5B40DE0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797413923;
	b=gIdYrcCT8oz9eRxz4hLH2R9J789h8evZxHV5GGlJ2dzAb512/faCwMBgKKEuZvmh683d
	 p7Z4J2JO3Y0JTBv+o/oWgvZR5iYvvOKUDQRfRq9jgzU1xlh31qeE46bv28cHhgXJXjWH6
	 4dJbT2SN2GRMmmDkCIyQhyU+giIfEZfSS0iXbclYvnaDDu5zTRm3HL2t0ytWKZ48lbDDy
	 4BAT1Ea0GY612Lh9M+Ffv/YwD3yshJ3LCedtw+mFQC7RHgGITkYP4XxBsVM59Qw+jbe8O
	 bWV4+KpOBQqh+jp1FTZXVgAWfCon6qnnibsMr03ZtfYLVVF/OmhJUhBXB+Oi+fI/Hwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797413923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
	b=Gx3CY2JgdbYbAfimdqQhdJRpgsYu9/Gl2lE+g+ogHyH5g5Lt0Yx4v62UjFL1zoLa0ZOq
	 bCEv3LDPdO66Ap/2O09+fnyKxtGEkCCOL9Zn2curvf4jngv9MKz3jAN3SI8e0EzIAr5X5
	 dpUGd0pcoJKipgJKf/jX3ERcHGRsI+W8z6iBvBhI7IQyfKk+yoiV926WXN0IMDiu4VxvD
	 BIzjkmMdkJjteK/XZFnEdjPSMqORgVdPcJL4g6GQOkEl6iph2o0dte+QH4Wh5PBqQ4F9i
	 pi8L/yvdYWcFdaiB3A+IF+XIEGaSsp+WYVS+rEdtKcyfK+0S60tiehZY106hEeUWN0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NrZ4pAYJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797413923;
	bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0Vx+trWQkq1Zxndisa8N66FHI5jgH/lYh6IIOtlJ+qvaFRUwsqEaPeVS0MqY2Eakh
	 V43AmLID4ksXz4c/BIThuMHDjU+gfBoPgrU/DyOsQQB1QMeYx2GKh3VoXbqcNqfQUQ
	 OoCBYIJN5oMJinNcquG89bCWCiDfcmp9TLl/OyXdlHJsfrA5Fwkh7xM6Y4TOt9YYdy
	 U+cwpalYTC6aH7HO9cSlbPlzb+iou4juQWVh/w20vwX0DtRumGYNYwuRGoj5tPwUId
	 ZXOZU0jbWMdw055YDthLA9GzM0rGFzuYyV/VwbURfIYQ5m+i6HIK6DhnT+8DEq+HCh
	 2jj2CnHWJssXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91A5B40DE0;
	Wed, 16 Dec 2026 09:38:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4DEFF4AB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:38:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33E1B40DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:38:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tl_UcvkdB5SR for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:38:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF87B40DBC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=NrZ4pAYJ
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EF87B40DBC
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:38:40 +0000 (UTC)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0e8bbc7a4so46875ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797413920; x=1798018720; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
 b=NrZ4pAYJxAIwUp0OCqbJ6Sz0Y7Kds9552SnUj8fxFIhN4qB9rQktlbdtLjnTnPDmjf
 tAKBGCpdmCXWwYFirIxL1iyYhf2HK9phzsTalnAk7PM1/4qKl60Kqf59F9Tej45KMQ4U
 zJNaKDvrIf9UQ5Rpy43LvEk+v33eDa/mmbPH3JwTI5MrmgwcgmMYw5Usmxg3jw25idOD
 vUGm+zEfTqHDS8RWjAwZKEqhjRHcTIojdIIAA3/jM6XkIKURTIczGoZ7+XKyUHDdGQBw
 XuC0ubOTMN8aDvVnGzceBr0jbWzgFiBiu/Uc3ijSH68zVURGQHYp7Qbx56y7d+PypbsW
 tyuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797413920; x=1798018720;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wqycgBCnStyiTra1ua/LJHAYDbMvWg252wJw1p+o+ao=;
 b=SDSONcW0EOK/TP2hU5rZrErbj+wPpz+dV23r1eWasw/zZG10ZLGYny0oYR/nbLbgRr
 TY373GxppM6+uAx4mi5ga0hFWsBbZjkZ7J+AflOsDpk340EfFENi5ETlph7cGdRNyOzQ
 YTAXqh6Y3SZ1EDKzQXTgGKM6T/VnzTwGazzHLTuiulynU15+MBcPXA+b1TsXO+UpvPQ5
 l/4cl98wiEoa+pT7ORC6rwwwVp/k6X0s5rkrVZK4aABjdM/xUmEUbmm1P/HP0BuuS/qE
 MESWHzWYDUsdmPOfoHO+aQjGGEQ8etEJxqMLPuS2Mu5bc5SITZ3gAZO9ICtjPdtG5MKH
 oJHg==
X-Gm-Message-State: AB4q+uFMqlxesr5l6inc7mbw6+KIhtHmxZ/BqNnCJYPzMi8Fjvwgaap2
 Q1oi289uGG5r2TCt2Yxrbwhoju+IIQPJPI90KGHuZptfOORd5uSX2CCzVCfkDD2AhlSlIluD0wQ
 6OL+0eS7oBDkSZC6W26UszGhBsalG4HJEd4PkeVUWcGP2X8F1243V/+wUDNrOWw==
X-Gm-Gg: AZFdTZfjfvNS3IZE0sKoeO88KNivs3Qh6pu4AYSTAFoNVPyktHedtecf1KRUxmD+9wz
 iqtLqvqSbm9XaxQWSukTlAHtvJTry8LAJ2OIOgss9jx4rHwaYHiF/ZBuOFg0HacBB2m8S0ZUS4I
 6IFefT7dUzOBOlfAYtE0IiJ5hHGYhABq3kSFGHovhefsmN917o+p1CpG/2EK+5IHKyZ2e+8Bk4j
 LeHhBcM2fOOsE3/XUi0GNAIIWyjir1ODOW2lyWhC+GYxl2Uh6bmnMbHqgL5t3AeFL3hGNbjbOIS
 2EZDcULjdV1mqr+nHPQVsLRzksIxOfn8oj3rFQdzWg2sTsH5UuyxyK6U1iR2usnPq1YCdtB4MRr
 rrKXbWAOT+hXDMibaAodAgwX+79qph6xSPIFj004z/+/LydncJBlDvcI2Kqf8zE6pR02IFczZ8J
 a5PrOD82Y8QNn8Os8jTJMtdwrcVy7MjyyV68Ai8A==
X-Received: by 2002:a17:903:fa5:b0:2e9:5a0b:9f3 with SMTP id
 d9443c01a7336-2f51ec7cafdmr2434105ad.7.1797413919423; Wed, 16 Dec 2026
 01:38:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-5-stani@google.com>
 <sashiko-outbox-221482@kernel.org>
In-Reply-To: <sashiko-outbox-221482@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:38:28 -0500
X-Gm-Features: Aa3M54pljM4CLHwfYgSUsTlzkgvRpg9cJ_eC2-6tHUUqS5SD5trl8krgH8lvp6w
Message-ID: <CAMGmCKfYkaC=FVDHAiZ-pkvwPB6rP3Vu5T9kOPu66XVvuEMmCg@mail.gmail.com>
Subject: Re: [PATCH iwl-next 04/15] idpf: psp: add psp offload initialization
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 4:29 PM UTC, sashiko-bot@kernel.org wrote:
> Once idpf_psp_register() is wired up, can calling idpf_psp_free() at this
> point in idpf_remove() cause a use-after-free on adapter->netdevs[0]?

Not in the complete series: the patch that registers the PSP device
(part 2, not posted yet) also unregisters it in idpf_remove(),
idpf_shutdown(), on a hard reset and in idpf_decfg_netdev(), always
before the netdev is freed, so idpf_psp_free() never
finds it registered. v2 drops the idpf_psp_unregister() call from
idpf_psp_free() anyway, and only adds idpf_psp_free() with the PSP work
it releases.

Stan
