Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888B3606A31D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 19:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ru6qOedG;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=PKiouoe5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6263B40599;
	Mon,  7 Dec 2026 19:41:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rcnvncUorpp1; Mon,  7 Dec 2026 19:41:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C02F405A9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796672515;
	b=esj1X1RbjXRPbh1k12TZ2JX/vX0InFouuh1uqahpwSFBvf3MI6ik1k16vxQGZ7Xhrjsp
	 EXDl7Aeh2Tsu3uuzO1Hz7EyNQtpi9CCOOJ/XNVXi9+dcgPbhdRNCiIMeZ0pcYarNkjjd9
	 yVR4Mnxx5wrrfaQtcGCGUEpzNhMIJICosln2iTNyA1VZENSkLkB34CVqmPg4TqSweOBzQ
	 Qg+LeEjLqRcVsSUk0uDmwQbm43dQ/Oo3wCHWqQt5sg21UMNBVyir7NPXNc16FhUuUH6Qy
	 B5NX0bXa/C/vkvkaHGUgifog2J5d3XVF/mUenA8LChOvgPv7oLZqgrbLSpzW1OM8Jcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4/tkPv5XfkuKeUNECYkYaNSL+f7JalYdeg2h8X3pYMo=;
	b=XxUMRHyNNLRibGkJ92NnkdNg/FdJjYFlvSJ/aO0hw74R01At2FQUO+GwhInvtUH3ZEG5
	 /QqIICGSOye1bbrWHRaAgfJ6lR3y1+49UNr59N/Di5xQ2hjYauoLCWudKdG8/qzTbcnJF
	 7s1Pd/Fy9ijzFqHLOogG5co1qldA0wULPQU6SOjzHPq27mRvNcJ44KnhdvpHm5mFjpW1h
	 NnzNGpniu6AuAYRmaiU+KoioEpYI/0/qCcTFmura1kO7myVmitZs+cEJY0JGBw4iDliYM
	 qCsJdmy+iV8Y5tAkiu+/oVkJec4F92hUR0DfwzgW6nBFaq1uNm8lkAafrUzJb3uGNUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796672515;
	bh=4/tkPv5XfkuKeUNECYkYaNSL+f7JalYdeg2h8X3pYMo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ru6qOedGXpKqFUcFY+KuHLx0ep8FNwD6AV0+d2m4jQqUInegT+fqUKfyf1OfjC13H
	 UlTrTIl/GA5F12Y1xy8qeLg6+13Jpk6riJcQuMrfQFMUXayo3WvA9vyIufi2N2z4jI
	 RU4EbXbcK08jIX9E6WusY/V6iH3+YdhpssIF79qTOcI9+jsKvJX0xRcRtAterUDRmC
	 eq+dwvO2tFpFAfh6kO9iHa9v7aCueJy6vvF3q1BF+ZcdWI8Lmdy+NI2xcJh3xuPKtE
	 QvWi2dJ+9KnNzIUQhm7R/3ku8LfCpwRRR057+WqggiFxumhtunki1bBK2/BIRHQ0kN
	 BkOf1e81iPHwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C02F405A9;
	Mon,  7 Dec 2026 19:41:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0382158
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:41:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9643040100
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:41:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l_PMxLK5Sipx for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 19:41:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 82F13400F1
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2600:3c01:e000:3a1::42"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c01:e000:3a1::42; helo=ms.lwn.net;
 envelope-from=corbet@lwn.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256
 header.s=20201203 header.b=PKiouoe5
Received: from ms.lwn.net (ms.lwn.net [IPv6:2600:3c01:e000:3a1::42])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 82F13400F1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 19:41:52 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net BBFBD40662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
 t=1796672510; bh=4/tkPv5XfkuKeUNECYkYaNSL+f7JalYdeg2h8X3pYMo=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
 b=PKiouoe5b/uAdFjAtFiYW5MrLMuKtD89B4x0jruhrvzd1LcTbxefEpWwr/qC86z0D
 CwsBMLtYm8QyikeUBEKGu6abOicsU73hspQ82mujgckWseET7pngBnzWxFGpwvq4xv
 nos52QcmSY2smUYAnHuSIxr3687H88IIUzCb9MulCzyYJV70DGgwHnbTJnSRzuR0MS
 vRyYGCj1M832LS/oVgstH0npaJfIxo+okBIicexlfZKQIis24bzE0SDW09BJxV8Tzb
 vD9QyGD5Q1UTO4dwq4SpPXpOCPRDi8MfuDjcK2a6kaJO+FfWzbaP7oAnb4p32mY+wh
 wB+qM6z+bHVlQ==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1)
 server-digest SHA256) (No client certificate requested)
 by ms.lwn.net (Postfix) with ESMTPSA id BBFBD40662;
 Mon,  7 Dec 2026 19:41:50 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, mchehab@kernel.org,
 aleksander.lobakin@intel.com, aleksandr.loktionov@intel.com,
 tudor.ambarus@linaro.org, bvanassche@acm.org, takano32@gmail.com, Omokefe
 Emmanuel Onanaroghene <emmaonana18@gmail.com>
Subject: Re: [PATCH v4] docs: kdoc: fix struct_group_tagged() parsing
 regression
In-Reply-To: <20261203211616.10272-1-emmaonana18@gmail.com>
References: <20261203211616.10272-1-emmaonana18@gmail.com>
Date: Mon, 07 Dec 2026 12:41:49 -0700
Message-ID: <87zeug2802.fsf@trenco.lwn.net>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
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
> Tested-by: TAKANO Mitsuhiro <takano32@gmail.com>
> Signed-off-by: Omokefe Emmanuel Onanaroghene <emmaonana18@gmail.com>
> ---
> v4:
>   - Rebase onto docs-next; drop the Assisted-by tag.
> v3: https://lore.kernel.org/all/20261129114700.12614-1-emmaonana18@gmail.com/
>   - Previous posting.
>  tools/lib/python/kdoc/kdoc_parser.py  |  4 ++-
>  tools/lib/python/kdoc/xforms_lists.py |  2 +-
>  tools/unittests/test_kdoc_parser.py   | 37 +++++++++++++++++++++++++++
>  3 files changed, 41 insertions(+), 2 deletions(-)

Applied, thanks.

jon
