Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BA8606A31A
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sGreDLdx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SV6VuSgK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0CF8607ED;
	Tue,  1 Dec 2026 15:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nY3_fCznuV23; Tue,  1 Dec 2026 15:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C0E85606DA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796140738;
	b=G8ssUUPjBACdbyDOavdqsNQdKy5aphVWt9v7TVSu56Y5ZphXCr/9zYV+ZYp6yCzrpR8Z
	 dWb5ki6398RaPNuqHNORutj4KJbRet2HvfACrJxyak0eGK6VD30JgUSuRvPrIMgnJaRKC
	 koHu9RBXUqmhPC6Sgq8i73h1/x3s56XngeWmznY64CFjbhzWovnMked+p+QqU9lWluhWI
	 LsDPompCc+jyijQ+lgBj8+vQYKxr/XUStnl/ZsaKcHfKFPtuIbCDpETu/6KeZOxJoISOr
	 0TbCNsB140laxYlGFPy2UsjcvHUEikJVpcHMUf9SfLdxEpDVh5OGe9Ub/OY1XDYI/Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796140738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=txk8zDNJL6KthPqsHuETQ4MO/mMGYkoTfhnD02V4n7c=;
	b=XPhCFesZSR7l3Tv6QbhZcagetWe42hnoe2ZzTC9byCNFMsTuD3gGcxfzu6heQyIjnY4l
	 tqhiEIfoTSoQDQtPUGHVPWjgf2FpUoYtKPSj2JiYFI1E3oCc8F6nco9QqagzdkIqfTtFU
	 M5DTHYPqkXY3c3bhSbxbF+qOJH8FxgCBcTpOPu3roqSAH4lIhpjiWNCGvb+3lqN1g5+YR
	 6bNaPv+u45KuDZ5a0EGS07WDlsXGGcati7dQUsND3W3dCGFABTPgcHpaTiM3OdWownDz8
	 G74QPgA+POObH6YZPal14M1JLw1oCzStJlWIJMfumnugxElLQ9VbrOp6lTlzR900JpQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796140738;
	bh=txk8zDNJL6KthPqsHuETQ4MO/mMGYkoTfhnD02V4n7c=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sGreDLdxfboWh3p3n2XxQyzIbVhi2UYaUgWD+uEIJdHiD9ulzYXm0aJTO29RdzU7R
	 5K74lmJSDFSB0A2Mtvq+A/+QKT85IbqQYU1nghbGVw1007eRAx8ugQlX+P/5M3mg/Q
	 F/SKetP1TPa4eMB8b2Z7gwbRFYedcFzBnNlDScK2lqRqtKm5yWfTmwqoGNMpG6e/hX
	 VtyxFxV5XQZK8XxDt3Ey3k56i7IPpHuGKAHrgQxAA0MaELGVArxWYFa3/3Rf9ZBPal
	 ljsg/2nKi7Bf+qgRICdtKXSxuiuqk1oRBCBhXjowXe1ZTK/h9FjuhCd6heEIdTgOXs
	 ytXNhlCNSfzYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0E85606DA;
	Tue,  1 Dec 2026 15:58:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B0C9D2BD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:58:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 969D580C95
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:58:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bO9fx9DgkKDY for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:58:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ABC8B80C04
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SV6VuSgK
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ABC8B80C04
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:58:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 201BF6227F;
 Tue,  1 Dec 2026 15:58:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536DD1F00893;
 Tue,  1 Dec 2026 15:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796140734;
 bh=txk8zDNJL6KthPqsHuETQ4MO/mMGYkoTfhnD02V4n7c=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=SV6VuSgKzN+m3nL1VAkmgEh3q0rtYzgCaBW8PsF3Kbmg/duGMFtzjF3C6ThfzSmyi
 ZCBj+FX4eOHe2JC6c1x+d2uKFAkPRcyAmSLNQJwaKAYDAu4QdHzK6VLDWGS+jCyn/R
 JpHOgNegkhaCoqm3VuF43BM74rEeiIczPy0GRN/XUwshl78Xvc6kyD7WR6XzSgmpnO
 MRHrMlKpV80JztMvuHJJoxx+75+UGvBbW3Emm/SeOPaKkx+usTt/GCmMX8jk0VlDUl
 337shuSWuHtPG17+uXcMv6HCcmk439LlrRQ3g1ie4gmee2oRzMnQ2wdZez2LicoV7S
 0PCzdrwwFcncQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com
Subject: Re: [PATCH net v2 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
In-Reply-To: <179612875635.3146.8031227810272631513@kernel.org>
References: <20261130123737.125432-3-bjorn@kernel.org>
 <179612875635.3146.8031227810272631513@kernel.org>
Date: Tue, 01 Dec 2026 16:58:52 +0100
Message-ID: <874icxouv7.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Medium]
> Does this description make the overflow look harder to hit than it is?

Yes, agreed. With 2K chunks, no UMEM headroom and the default MTU, a
full-size frame that a program passes on ice, idpf or gve already
overwrites the shared info of the new skb. Head needs 256 + 1514 + 320 =
2090 bytes and gets 2048, so up to 48 bytes of the shared info come from
the packet.

The fix is the same for both cases, so I'd rather not respin only for
the changelog.
