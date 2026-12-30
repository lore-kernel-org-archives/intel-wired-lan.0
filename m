Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1575C606A335
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 02:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XH9M2Hui;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnWaRSVF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5FF560687;
	Wed, 30 Dec 2026 02:36:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yBa4NvyA81SL; Wed, 30 Dec 2026 02:36:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 67F6960629
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798598200;
	b=PH3I3yRBROgJmvaU4h42O6hDplWO0xtmjDvOgqTSYq5pQB14U/BxavJvyY7KyLMu2wNK
	 i5+ABgYpxtJYivbWPKxRBvdEtIeOpvvC2c8mRCsE8Wbh8G+GB2KvMBfwx8lLhlkcuO9rr
	 12hjpSykneAbPoxCmVjT34hqcUGOZJZPr8mlbM1nNwEwudgiR6JEJOYe4yv73Ss1URED0
	 DN8rI8G+zw8oheEd03GL/tl2Sm1rMRtenLGbDTwYaFYZSCSi4jqYyvqCubVx3ilf2BzPU
	 +kIf1fqmacSkNoHiUgj6onoYQQeFdYrbItqm9vk4tFYQWMA5WQK+2YhiciSv/fBQAJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798598200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PA5mjqQqfUaUFMPi78NVbuaRlI/RMEwnhLPUGOH8xWo=;
	b=UuOVkoIjRCxJCTttPR1JWjAo7vm1hLLGyGaSjnc7JDHwct5akytHYv4/mKLEJ89948Ly
	 EbnlHyYWG5w0cRTtAhZxGK+jFr0Z9gpT7usPmQrDQSItEw5jEr9U8A6D7t3bjzC7XqSS8
	 lhClpqZxvb9pt7SNoIJGlMp+yO3Sv8d3F4smOkYaJ4FyKBYB6qnspxili0mUJohpVQJCs
	 GGEpntbWMZ1VMprzNXnQAztRuCOnTXzYDgBE5QPB3JLb4U/Dfzx0CAJTnt71GPk0bRiVQ
	 KBtZARBstKjQ2UuWJr8dY6Zn6aRxmyGrk2dBwxOOzsiGvUPxRchGobcxPhp9i9/hLRQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnWaRSVF;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798598200;
	bh=PA5mjqQqfUaUFMPi78NVbuaRlI/RMEwnhLPUGOH8xWo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XH9M2HuiZsFh+wmfcJGMAxgvvpaRwb5/NTj8Q7aifQGKq8QgsqQ3ZFZygJyDmJe7G
	 4tfRfYuZbrqdGtQi1zcI4IhIX6fWFY+9YUVAYwdQJXSz/xnLQCH1Nk5Uv2IhiPi+7C
	 uc/mPYquux6/66/GkTQEAGYZ13xlmtH88OoR+VrWe04QJkusPgHPPmEgZMNEXdi1Lq
	 oa4uwTHUP2D4m4nhfJdbyOI0ViTg7EWPCcw0Y1BU5URKVNofmoCwoTjS2E72dPG8vq
	 gtgxrzqefXHicSl2nZLtKqaugtDhS18NNawoRRAP3w9nf5GKDmzVdmTs4OAm/B7dHB
	 G6oLr3DGvIZHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 67F6960629;
	Wed, 30 Dec 2026 02:36:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id BEDC52F5
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:36:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A021860629
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:36:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qRzUdBdTSOfp for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 02:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA5F8605D8
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=kuba@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=nnWaRSVF
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA5F8605D8
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 02:36:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E4497609D1;
 Wed, 30 Dec 2026 02:36:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5D81F000DE;
 Wed, 30 Dec 2026 02:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798598195;
 bh=PA5mjqQqfUaUFMPi78NVbuaRlI/RMEwnhLPUGOH8xWo=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=nnWaRSVFIljPyK/kRQgXAo2eo1xbmedydAohTgb9zpUp8wFVNwS3Nn3yLSE/dzuR5
 /hrQPF0Cdgw4nX64guwlqz053BkSj0CFE+DEMv/ih3WeZ59Pq+FsuTHPTg5Wb7/b9p
 8jfmahr4NwMBVNW8KK/qrruyoo6c6hjqbufJx7sR3fkEdQyjvx6oyGEPXR5LMEbc+p
 FLspAAs1/qUIp9ObG6q133V8ZorJkDo+tkEMAL86ffd0SY4QK90U11GR10AQkYu5Uj
 IXx67k3B7TqvGPFe18eJplGD8/40elUudPNe+XjZCPT/CJb5iyNl7nRNJ3wa7f7V45
 KH7tjye/EMYJg==
Date: Tue, 29 Dec 2026 18:36:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Aleksandr Loktionov
 <aleksandr.loktionov@intel.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] ice: handle 200G PHY types in media type and PHY
 type dump
Message-ID: <20261229183634.3b7fb636@kernel.org>
In-Reply-To: <20261229183401.4c7ef7c0@kernel.org>
References: <179800897210.3075337.13439309658448023989@gmail.com>
 <20261229183401.4c7ef7c0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 18:34:01 -0800 Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 06:56:12 +0000 Alex Guo wrote:
> >     It has not been reproduced at runtime. Compile-tested only (x86_64
> >     allmodconfig); not tested on E830 hardware.  
> 
> Someone that does have this device should probably properly test 200G
> support and address all the bugs at once, not this piecemeal LLM stuff.

I see the other patch now. Ugh. Once again, please try not to submit one
patch series to linux networking at a time (or preferably find another
subsystem to experiment with you LLM on).
