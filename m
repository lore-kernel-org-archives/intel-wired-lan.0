Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B10606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 09:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dQVSBHfp;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8wmIY17
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE16240EE8;
	Wed, 16 Dec 2026 09:40:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9OqpZHU2NrGI; Wed, 16 Dec 2026 09:40:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 392B040EE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797414058;
	b=OiX4NPIeXovZEZ2qK4ITE5zJtgT2iw41OK2KlXdW2Xou2IUdRSk95/nt8IqrxAuDCiYF
	 CtFn1/a+4xL6w+oTufjYYs/6TKGOFmW+mOIn2gg+1OaDsKAqkpNmQTsq9og/oKUL5TSEL
	 jzJv9BWsX94V/l4kvif7PI5GIes/Bz1iK/fdjXcTxmcACi5WqvaSHChsI2U8ubpFHNpZ0
	 qghR6RMxJRn5vIam8M4wBHRW+RksR25fRzblNjRLuJJz1zHIGa2OY/E+PgIaEYbZY5n/i
	 pONfP3K5MYvqoDZCT+MP/UH2JfVnaqx3+j0n04tMUUhMrE6C4XhQJeA4ZIOzGzNyNLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797414058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
	b=UCEi/XwmMF4R+SFriEKFIeprInBVSiYTYwzo4lshMRuAwL1Q3Ek458DtAvcTS9Lq6pZS
	 nJS8LUcKFuzJtuOBtNmooTQUq7hW8sEd3jagFi9NAjlDB4cLeZaSlPywyR/gptu5LCIx8
	 7dw3WdrsAOlQIUVJyAK5nhQa9OmgN0FfeD1TSvIW0V284kBnIYK+rs7V+esjnuzhwN5jf
	 NWb9WE59IeLPGUIgA+DOAVVrqg4iZ4Cojyd9CoBXNPfPDcgLmif5Dc8NwAug7Ntl9noh6
	 E6N0gT4HSQkWIYs9F7tK3GE3W0cmWj8Ndt5hy6TA/UiZWGhKC/YKxzQKqv8OukJqlTA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797414058;
	bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dQVSBHfpbLDt7rw5LexhmKSQYu8MnJWBYOQH+I5nwfK8XLuJuv6Z4S1Lk/kxRM24C
	 ME+T9zn+iO4IEV0t0h5CxzFlnnTnmgu+uu4zTfOiU5kPlLJFDclsKztM0YAXy6EUBR
	 TuL42frrPJurM73cjBUetsA47lHyJ/n6ZEKe9zHNuN0myhljBYZToG4A5rjSYGkZIl
	 sQlQyyOoBnwjXwKMG/C6MaBu+7GeN6fusjlXcdvVvltpLkqN7LBZjl80lJoeLklUq0
	 52/HDBWD+pbKVBINd8RG/Rj5C1wEBJk9J+7ZTYRqwByTYfVHTqC6atRz6G4YGa190Y
	 hgrt1a4lXW4LQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 392B040EE9;
	Wed, 16 Dec 2026 09:40:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D5042111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BAE268205F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gm23qlslh4Nn for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 09:40:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BFA68201B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::629; helo=mail-pl1-x629.google.com;
 envelope-from=stani@google.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=Z8wmIY17
Received: from mail-pl1-x629.google.com (mail-pl1-x629.google.com
 [IPv6:2607:f8b0:4864:20::629])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2BFA68201B
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 09:40:55 +0000 (UTC)
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f429e7f22eso34715ad.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 01:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797414055; x=1798018855; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
 b=Z8wmIY17+JPiBH4TdqERcI7se/hctOT4SxImLy8pfy102vt/yyR3MJ+mhxOQssCQk0
 DjJj3mEVHuANBGdtUFmP4P0+PWQ+PVBlR6RSxTdiJZ7BMJsAlHbL5ouR+y5Pa+o+LuQR
 8olnfCkqNv5wERFZFWsNPcSVfia8vEJVK+Ox7QvX4u1/nNvLhtE0KoOH/4dlp4IdkO81
 Z6YDYn4q47dNjPYsY5sPTE/kpEBU5/RDW8+88ewdCqOxf7aEGPMiuy+sjT3VmTEEMRrl
 bu/5/r1EUZbWNBW+oiD1rCOiog2mzFu3+FRdQd7gArtLpEr8cEUnWvlsfuBKd6sqijQA
 ByWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414055; x=1798018855;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XvhGyZysGfPr8OAFCThRe9Kca5wxcCBM5ykYOfHfoww=;
 b=K/PIyqzBDlntUqBCGIlMd/IZi3naINCE0lXjdkoVgMYeLENDFRnApFPW3HQz3qfUH0
 VNGGNjKvR6Ldmc9AIkJt3e2AofpunFyZNMnKmKzkm1+o1NzAFI5iVM31k4+FsxHlaspV
 qe+NCjfmszXUhmTXujzvxMNIGDTEaZYj+fA9lTgio8bMYaFTdvigQIvTsDJJPey6V4pR
 Ml6Dv+3LXI1pnBslD70K9Po1N+vYUNxQrfPSx6VuXJEIvenpGRahySDRO4CuJ15A21sd
 QcMKIEa8aG5o/TinwrQ82MO+OReUPUjO6Ee8EwYPaf7kRpxmkA/Y0Udx53Aa7yt3pDCd
 kpzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErECH7B+rCDBnQEdPCpOf0ei5aFp9GI6WcCMFiZmJi8sTH8/ZO+1yRIlNko+xoi90Rx/8cGP2XsuAeJi8e/e8BU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG1uv/Ydl3V7Ls57CE1Q7kRkn2KcFi5NDS6um0LZ5NG3BvJ8TtM
 QZojT9xhcFLX4OJ7BIjF7ugWiozppE2zH6Ae2W7G+LI6uxOHPD06FHBDJ6IHAwlyfIcAPDP2VOw
 o+B0uD8GpWdfDkXx0OJp645yscdSUS+d+pibg4XVg
X-Gm-Gg: AZFdTZfsgATRsfRtGvI4+OFUy9Yyybnb5OOzUan28tBSYhUU4GgoviukBxdvRri0Iwo
 Yw0rH1s0fAEYuP7av/WUKmzM+ZI/SsgwkBnZccQVJl2o0c1pjQfE2dVSdwu27QnfbWFDO4DAMeE
 r9NwGPfdg97m8S5yMKpqxw57XZW/jzQ1ABmPUF21AQNxok3NGm5jYIuaU9TXcX1H8xmLyI6sOgy
 oQQFH06Ic0PyKi7rCURah8FYUwmdd+RpbCrWda/2SaMFrzeD0in+9t/r1bk9/NdlI3Z2NF1DM4s
 pMoq2OCTKdGxG+El4pJgdkTzdBPb3vKO7WyplKn2rXnNr+XdsSTdGj6qrJCmnLnYuBVGu11GElY
 MKUUElhxe2JRT9hhzKnKEUq1/EdfSw0/pN7wxuJg/8QkucYk52GUxpzlRof/Gas3fubxvmfjGZ+
 cL6k0Cgd4oujhG+9jk
X-Received: by 2002:a17:903:3c66:b0:2f1:b89c:159f with SMTP id
 d9443c01a7336-2f5207c69a2mr2101775ad.36.1797414054483; Wed, 16 Dec 2026
 01:40:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com>
 <20261117145522.1910636-9-stani@google.com>
 <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
In-Reply-To: <DMXSBWB0425F.1NVVQK5JZ4IIW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:40:42 -0500
X-Gm-Features: Aa3M54qY6-cektZw0Qbigs2wwjTeg9GXM2YNv39IWrWePd2hUxFbJ2HOtUjM0XM
Message-ID: <CAMGmCKfngRCoE8bYyNWtUH51NSO_Q1nr6X6DFbWVj72XaefpzA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 08/15] idpf: psp: add support for psp rx key
 allocation
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Nov 17, 2026 at 3:57 PM EST, Daniel Zahka wrote:
>> + if (!(spi & PSP_SPI_KEY_ID)) {
>> + net_warn_ratelimited("%s: invalid SPI %#x\n", __func__, spi);
>> + err = -EIO;
>
> nit: seems a bit defensive not to trust the fw to provide a valid SPI.
> No issues with keeping it around though.

Agreed, I'll drop it in v2.

Stan
