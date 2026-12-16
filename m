Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89939606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=KolE/dOn;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZXxAiN7w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 61EAA8206E;
	Wed, 16 Dec 2026 09:44:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IHGxw5ZfwUZg; Wed, 16 Dec 2026 09:44:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 036338205F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414275;
	b=SD7tpwVvhZRzIs5FWalRX8OnCOlls9t9/JbKW3CN8GGm5ihop4qcnRdYn6cBKkcgDlik
	 oNfNo/Cupz+IHwShXnF+ZKDcM055aNEI6GyZBYn9SmlrVF2awXSjtTA/Ud/L08iO8UY82
	 GWPkeaxFmrUJTynVQqdVdUjZ52M77kDYQGvltXy0piNBTXKBf9/HmSYqrKyubOHOK7C6s
	 RhmInu9/k1n4IpXK1WytwbB9eWEpai28F6A7TC4UCdhk56C7vWjFPSOwxcuy8ZwC57gb3
	 wJXdBSCdxlkUu4r7vaYcUx3K+zkkMnNnkYgnLKVgw3wKwi7+bYX1AeCIT8CJISC8o1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
	b=b17BNK0BRJi/w+AxnhiZQse5Z6FtT7XId/d+fusYroun+DtyKX4gEpg764ZsXJPC4gZx
	 34cVaoWJ4qe2WF/PTEC6b1PmBVzdLPaAg6NFizqvGxTR394TXh614ZJsDziXZDhttJsw1
	 u0RFNYiAFvs6CLeRRtZkZzUG/zvWrsd/j4yKIk8Qtx7KZRfCfrRWJPaoSqdTkNTCVt0hG
	 Z9iHS1mHAfmcm1cMQKsrtPKEjreRBVpEUIfvn1gxpiMPG8irUzNmqPTjQSZGIIepmXslr
	 r2PSM8PnRTAxzhEJm3W5F9GHIQ4M0DuA3HfvYq+Z/onOyQuzOnAiI1EPVvVTaF7YCOQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414275;
	bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KolE/dOn0Sy6li0M1iUmyUsR77parNCXAeKxqw+TGP90JBOuu4rBmteATyVV4dsMp
	 Kjfx4I/X+uCcmuo7UAeR4zu9UyO5qDY0AW4xUnrQyCTQwIefjrzzqzXO4y8IinacZ6
	 WyKIJYEZi2hRwgd+fDObNz2XVWEFGWS8YHgyK43F3yX0hvsZx4QwrNqFBiQSCypBHT
	 7A1yrgnjiTvHaAqF4haRsj0XLqqp2T1sCknXIG+YsJ9hsx/zI3I7XJP5OO43DOGZAe
	 02MDwlsrR/Ah3CGf3G062zoaOOM5IHJ91QWgfKhkl6vmq6TghsMmM6Jhp4rzhS5aFm
	 K2AHcbOPTs/ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 036338205F;
	Wed, 16 Dec 2026 09:44:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 37166111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:44:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2910A40677
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:44:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EjbnJ6TdNAXe for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:44:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A007C4009B
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZXxAiN7w
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A007C4009B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:44:33 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f429e7f22eso35005ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797414273; x=1798019073; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
 b=ZXxAiN7w9vyc5dQYL1gsT2K8lr65SyRgRyqFysHN7LFdQ3q3DrdfArQDFSDpdqbSoL
 5WFAKhJeYgF9oDRxbK8yyed7qrMJ2PbS5ah0eyeLP+Xy5ays9m9f5L0DD+rZfxg11VSb
 ivNFhG+PhdE2ZwMrpZmAlVALBtWirFaP1YC670Ecozv3joM0pkxz0NH8i0Zm/AoMEsfi
 +/BKiqAvQpxnaITuiG0rgAAEJpyqBF5RQHOAeEIWaVWSmNQCXnUqQEdsB0rSt1FXzSIi
 UChvyaIvQFVRmaCJ9QA4VYj/wCooo6e91GZKj3/CXKxTYcrWSJ1EvGvQEN6mzJ8TbcIw
 YDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414273; x=1798019073;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=j2d0m/XZpQd12BBmrPTUEBuUGj6nQDlQKdpGTlxdMaE=;
 b=kROvtDcarNN0VrWasqs9h781rY+YdZ0wa425z1zg0ZyeTZhWut2nHBILTz4TkWisw/
 FJ3zRz4CHGcEZmIQvcRQTI8VDnXVLVYscXOzN3IygTB2ONUyipqCR/Z5sifqsRlXLVRf
 VuKx4/LFdFSBNG2YI8g4T7SV4JGioqrqhlkqhU5V6UU/8882D4QxBSbss2Vxp5uy0W0+
 WhLWhjMHMTh9dYUD7lzbiRERlBOrC2lz27BIYEhlNeWbmFUNwdMqX8KLN2XDJF075Ehb
 ouPIp3Rmps3c6YV5z7cUetJjm44/McOg4L+Sleu7ZSiPfFsGqBnVD82XDrLCR8JQiL3p
 0GrA==
X-Gm-Message-State: AB4q+uEoL2e/25+gUJH6IVFJACd53jEDdcemqn/jHqHfYrQzwMokwLr2
 TCC+7Awixo7ZU4KLmPWBZ1Og2Usx+lT7orO5dQe4rmou81nXjv80iqns+dTomgf56OsUj/A5hr8
 UlnCjiHNJvaO/fCoVVeS207nm/PzlIz04LYdKzaDsji2ykFXCfKA0hDBSVMvEOw==
X-Gm-Gg: AZFdTZfu2ELgVFs/WAsRBAEz7AU9o7jZFMZNRyneW/wuMTHYTf3UJjLP7EkLWbzPGpU
 bVOTLldxilZVJjQyuSBqtu4ItSpYc9LpGOxy1Ww5Xv4pcmeAH2aUDoPYhw7lat/fhrLQP1c4cBN
 xenph1Ex8Ecz3YduSBC9lH6DWFMMTgg0tLBJTsMxZH1Dmmic3gdPqCLv4I7Wwb5elHQyLtfTfLe
 uOnB3GHENL1KV8tvCm54L9AWjpxGXuTS+8gpqynsQa1S0TXVSHSAFx+BajYKqR2kGICAF4Reisk
 0bmfTqrmGTVuHGzXPWwZle9AM9s+sU2HOJ1fLAbbFrXUEa4HR0k4Ft9kUAa+etwyjhRnbnJh2yG
 dIuzQ5L4NNQvshjHI3aa6bOdrkRgtywOwd2130bhweGU8g6ESXk+hiJ2KAr1tuXaosLWaNY1JKY
 Bb6EjrSMvWdlwbwfLE
X-Received: by 2002:a17:902:d490:b0:2eb:19f0:6e2a with SMTP id
 d9443c01a7336-2f51ec4e94emr2195175ad.8.1797414272147; Wed, 16 Dec 2026
 01:44:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-14-stani@google.com>
 <sashiko-outbox-221491@kernel.org>
In-Reply-To: <sashiko-outbox-221491@kernel.org>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:44:20 -0500
X-Gm-Features: Aa3M54qHtMtVDRbGnuMtpXeOZpNH684sqxJ7B5EYDfITBrUkHImuxg-78v7Ve-U
Message-ID: <CAMGmCKc6P+9uZv187cuvxN8TicuZ0mjidui-qzpck8ESJkxZhw@mail.gmail.com>
Subject: Re: [PATCH iwl-next 13/15] idpf: psp: add psp work and tx key
 insertion completion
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
> Thank you for your contribution! Sashiko AI review found no new issues
> in this patch, but noticed 2 related pre-existing issues it does not
> introduce:
> - [Critical] idpf: double free of vport->txqs in
>   idpf_initiate_soft_reset() [1]
> - [Critical] idpf: use-after-free in
>   idpf_ptp_get_txq_tstamp_capability() [2]

Both are independent of this series, I'll look at them separately.

Stan
