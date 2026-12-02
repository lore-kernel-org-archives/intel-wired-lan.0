Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EBC606A322
	for <intel-wired-lan@archiver.kernel.org>; Wed,  2 Dec 2026 19:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=yaKuoQmY;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=BKwC0/2h
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 402DA61BB0;
	Wed,  2 Dec 2026 19:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xx0mc6swmkM4; Wed,  2 Dec 2026 19:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C67861B11
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796241314;
	b=o5UJciWVBbFEcMNR0WtFbQ/+pSd9eJBwxdxRB5+C2XZzxeYzLdCTPgsFpDPvpoEwawYy
	 SX4gW2m0HekE+gFWGqbbdWmHKxzjoQOksDXB95BploWGUGTJuNK5OQb5idLHFGjePrri+
	 F53LYf+0oke6XYNnSAN2bvmSa9UVKt47okgF3xm9eOjlUweyFs6IxbT99d53GmqUku4e5
	 3Li//28pn6LIbTTB3+SJQ6LJnnbvnZzdsI4fm6fhnSdgYzDgnlrTzMKgcLMSDWLRCLpfl
	 bWf0xuxjO3xdti+/kVHTkyqpSVg7/f4P0KFD48pJ+A37VTmEGK+fZcAXqqiqfuZvEqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241314;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3n8XSsmvAt2cGZRiexyGeyLW8aTS9asGEJ3vzeJ9+oc=;
	b=EzdBGx208IkbSNrppBpNdE4HqDc3Lvl4rjdwNXMybF+Vsm4Ep/P0Z9X6lp/lXcsIEKUz
	 9p9m6XBguaVZ1oZPS9CGWKTzOZ2t+0r9bjZNuUcwcD/U7MitVwAehKwt/0UsPvoAiLB18
	 rctfANWzbK0u+n01LNT7Tvge1Yze5Cy5nVfgggufShb3yN2l/+7BrB4ZNGY5X+YMHc/9L
	 f3CbPEz3bHfg+Bj//cNEJfn9J2SAqL+uI2bVLg/9cIQX14XSdTIHM0f6SC9usk5i3CySK
	 UGei3zHhNwOAzhRQYVAduLLMMCWO0jw3YpW9PG0NnuLxGBSbM7xsZsunDcWTsKO3+QA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796241314;
	bh=3n8XSsmvAt2cGZRiexyGeyLW8aTS9asGEJ3vzeJ9+oc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yaKuoQmYNgXNjQpJ8Esq2o+423zFvEsQI7OGhQ6VP6oeENHTHQMuvZTfaa1j5vwMg
	 z8knP0cs7MKPuGHI7zEu0Ubu96zSTA2FXFGLozwQUDqUwsla3OivA7yuCkfHXIvf8r
	 tfGGB8mpT20uKuw6mp6uOThCpxRNhoG07A8oDx/CP+93w5xKuT+YHAjSbilIH0T4Gj
	 kn1jC2Oly5R4qB7Mkbu3d2fLJS+Xh2LR0It6+f2MtwGnj2q0K05+rSvEuHdmY98PLm
	 gbHwiCXc6J20YoVgGUWSNF1FPtZpgt+MI3zPXdQLPVVq6N0LN0RshRnzrrdMEI5gUy
	 JyziCfePynEgw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C67861B11;
	Wed,  2 Dec 2026 19:55:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D09833E
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 19:55:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 73BA286288
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 19:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7I_0E2tvRvIz for <intel-wired-lan@lists.osuosl.org>;
 Wed,  2 Dec 2026 19:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6184E8626F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2600:3c01:e000:3a1::42"
X-Greylist: delayed 431 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 02 Dec 2026 19:55:11 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256
 header.s=20201203 header.b=BKwC0/2h
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c01:e000:3a1::42; helo=ms.lwn.net;
 envelope-from=corbet@lwn.net; receiver=<UNKNOWN> 
Received: from ms.lwn.net (ms.lwn.net [IPv6:2600:3c01:e000:3a1::42])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6184E8626F
 for <intel-wired-lan@lists.osuosl.org>; Wed,  2 Dec 2026 19:55:10 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net 7214E40904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
 t=1796240877; bh=3n8XSsmvAt2cGZRiexyGeyLW8aTS9asGEJ3vzeJ9+oc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=BKwC0/2hxzSqxAtAbJsmubLletcS5Qg3AliKamsDIzvwW3v3YfD5WbnMuGy/DLits
 CZGSvYr7ZBZ+lMbjbBNMps2U7MvXEE8pul50QMN/lNa8jveZ+lw/28wZmkDnKwK6tX
 FdHLvgJjfk3vkfw9q5YVBXLyM0HeQCl141MLsGfY+IGsHRe5A7bhd/pgQI/ixf/qR6
 D9WtKVxj9L1mqxddmTomjohmgsh0LXkJe5rXMh4flvg3OtD4+jN3BX2GKA71wkGArk
 LFiU82MqL21P0kjUYx8O0CB3Ph51wo0aak616BEA7L3gthq3hHKWY6aEdP7YzV0uzc
 zVrGRBJt5Ky3A==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1)
 server-digest SHA256) (No client certificate requested)
 by ms.lwn.net (Postfix) with ESMTPSA id 7214E40904;
 Wed,  2 Dec 2026 19:47:57 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com, Omokefe
 Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: Re: [PATCH v3] docs: kdoc: fix struct_group_tagged() parsing
 regression
In-Reply-To: <20261129114700.12614-1-emmaonana18@gmail.com>
References: <20261129114700.12614-1-emmaonana18@gmail.com>
Date: Wed, 02 Dec 2026 12:47:56 -0700
Message-ID: <87cxrjbh1v.fsf@trenco.lwn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com> writes:

> kernel-doc reports struct_group_tagged() members as excess because
> the macro transformation rewrites it to an anonymous struct and drops their
> member names.
>
> Keep the tag and member name when transforming struct_group_tagged(). The
> nested members are then recorded as names such as fast.order; accept the
> existing unqualified @order documentation tag during validation.
>
> Add a regression test based on struct page_pool_params.
>
> Reported-by: Randy Dunlap <rdunlap@infradead.org>
> Link: https://lore.kernel.org/all/0cf8ea5f-418f-45f0-907c-3d1ed4f03e9f@infradead.org/
> Fixes: 2f07ddbd5793 ("docs: xforms_lists: better evaluate struct_group macros")
> Assisted-by: LLM

That tag is no longer needed.

> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>

This patch is not even close to applying to docs-next; you appear to
have built it against 7.4-rc4, which is not helpful.  Please resubmit
based on docs-next.

Thanks,

jon
