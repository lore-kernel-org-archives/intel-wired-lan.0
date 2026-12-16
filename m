Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB8606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 13:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sMQzEOye;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RtmSZv+L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5DD4821ED;
	Wed, 16 Dec 2026 13:52:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XvZ58NtiASun; Wed, 16 Dec 2026 13:52:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 249FB821F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429166;
	b=dZIo989AYDpEsrNBJocXO+ZkXxF33A5PZhk6uu0MVeKCaPTJns7C+2vYW9TKBn99BOSC
	 IwwWwkWcsx7zKI/aBxdpeFqQZZSUbhyEmE3+kEDwSugpZoUm8aAIdTNZcWnvTXFwT4wug
	 LIlvl9peRQ4jeEnu5+tw72nrJWac/Mn4RBNN1+qgqeyfRBizqAnobk/H6mxzgwGKDLLZ8
	 J/DdWcTKKBkihgL/E+Epd7fSO6Ht00FdJbGlIQTK2rrGf7Z6QVhMzh+1gJjIY9rsR3E/x
	 KNqcf4xfrTmit4ooKa1HAKynr3jhnZgGxSCreQMCugqsDKZ/bS0/zUUxS9D+s9WJy1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429166;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=h2fbJu/nug/3J48aZLjXXPCmdrqG8K5IMfwIUlMbiqE=;
	b=k400lkmaIHTDmuHzcSFx4zdjmpmaGkHCePuqSYdhitojBrGqSy4kALOevV1/zz8QpgsS
	 2TWf0VJ4daauQIvHz0jz91JAB9hjvYAH0JIPaHkb7zNxisXc6FiXRcDzspLj8z/YzXcks
	 eIGLkBEj5rlvh1L9/QY6l0+Dv9iHzEA1t5MJoEVybN5Ez1aL4db/VOQ9X2O5Ba86fzgYR
	 TMaR8aMqRmBI58M5mIjemyXg6Z4FDQ6pFxIgzngbGBo+SngWhZtIfdaQNnHkdqCbubefB
	 3hzgwrK1DX57hdxuHJOexcich+6kqbwujrw7RQcZptyAMjyXuFY5Z5vlGs1NGCgLTnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797429166;
	bh=h2fbJu/nug/3J48aZLjXXPCmdrqG8K5IMfwIUlMbiqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sMQzEOye6VkEIXqJ5qI7Bb6dwM7JGLgJotV9rLMdS7aSZu13TCCDvdwb71uDeieB/
	 kGIp4RXUxh1hCHM3HHFtS1tsAlkMJdXbEHfsx0TGSi97cyvFVjs1pUIpwoRxB7qjYn
	 ooFwj5a1auc0kFRiH1F5OIBF0SUrgDNFCAwav0idqravOCP5OCNXJMfRDNTf5xzXrC
	 F3j8WSEXb5d1Ng5BkTZJ9s4C70RY0GGYGaNzqB5muzZmge4AkeGK744EmCiSOaJHiF
	 PXpN37eUMMFSPL4dNufmGnYxOVQaAeN0Y7nwmRDFjiuavzWPErAdmRze5dhsW7sfXV
	 MiNopsLlaXp0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 249FB821F5;
	Wed, 16 Dec 2026 13:52:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E2E21111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 13:52:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C919B60AA6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 13:52:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1HC8I3rdAkrb for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 13:52:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DF09360A8F
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=hawk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RtmSZv+L
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF09360A8F
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 13:52:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F3A4060138;
 Wed, 16 Dec 2026 13:52:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E751F00936;
 Wed, 16 Dec 2026 13:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429161;
 bh=h2fbJu/nug/3J48aZLjXXPCmdrqG8K5IMfwIUlMbiqE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=RtmSZv+Lkax2hlsw4gr6/lDdinbRehXXGFnpPyNp/5QB4OFa363sChfXeIMk7XvDV
 rNzRRAiqJ1g0ArvgqolNf1l9hXwiYT5Ct1VcuuV2PjjzJxp7rzLOr46iXQ8RGEhREw
 de61oDn4eyl+1lbBoTBJCrlAkpxafA7lsPU9iQt2yj0RWKt3isb3mWAHnZsoJFQd1E
 2bOxsEltvW9jBm7LGdzsPlO1HgsS7lfGNzrwXcb0BuxE9Rw+bYpAA31VkPXeIp7/7S
 9JpFuoS3BvtPFAT42MBCNOYO2OJm3ySG0/C4FrHdBsoXhHrmncbowJNnRzCsI+oQy+
 kqrGch6SBJ3aw==
From: Jesper Dangaard Brouer <hawk@kernel.org>
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Jesper Dangaard Brouer <hawk@kernel.org>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Brian Vazquez <brianvv@google.com>, David Decotigny <decot@google.com>,
 Li Li <boolli@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 Toke Hoiland-Jorgensen <toke@redhat.com>,
 Mina Almasry <almasrymina@google.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH v3 iwl-next 0/5] idpf: Avoid IOVA exhaustion under DMA-FQ
 IOMMU.
Date: Wed, 16 Dec 2026 14:52:36 +0100
Message-ID: <20261216135236.1959324-1-hawk@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ayCVeKTe-SLm3B7A@google.com>
References: <ayCVeKTe-SLm3B7A@google.com>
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 10:20:35 +0900, Kuniyuki Iwashima wrote:
[...]
> It worked without regression, so I'll switch to it in v4.

Before you send v4, please add netdev, Toke, and Mina to Cc (added
here).

Patches 3 and 4 change core page_pool and netmem code, so this series
needs review on netdev. Toke wrote the page_pool XArray DMA tracking
that patch 4 builds on. Mina has been working heavily on page_pool
and netmem, and can help bridge context on the IOMMU DMA work.

For the newly Cc'd folks, here are the v3 links:
- Cover: https://lore.kernel.org/all/20261207090747.2862150-1-kuniyu@google.com/
- Patch 4/5 (page_pool): https://lore.kernel.org/all/20261207090747.2862150-5-kuniyu@google.com/

I plan to do a closer review of the page_pool DMA unmap approach once
v4 lands on netdev (or here on v3 if you prefer).

--Jesper
