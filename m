Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58102606A332
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 13:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TaN0ElTV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=dMZBlW4n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3360060708;
	Mon, 30 Nov 2026 13:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ydBQoqwiBUf; Mon, 30 Nov 2026 13:31:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 58B1360721
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796045504;
	b=MirzVhK6Z2Rcj2aPippsQTIU3i5Kl1VD/bsitjwiixGekgVu9PNAxTZif/ksC5gsTGL5
	 X8T3SxFOxtbkZL+xr4pl99OGRLSfw9PgVmAAm5Aaq+BktBEssOnL8hLldBpjBXxjFo21M
	 eJZ+uoe+g9Ehfhx2rtpjr6ht/Dyenv7s+IFtdIpaojSjiR9FP2xrx6NxFW5X0FdpnyLLM
	 kvNE4IngWllLmnNEfHBoAFkBZ+SPxgMHH+5plAj3U3xetWx2btYJnSQu82KVYkxtKbYiS
	 aXOgt9CPm/8CpND4+Y2eSi3BQTN/A7b9+ZvagiQbHB9O3TaTam9X9MLa8EAhxAXlkig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796045504;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=aCdU/mrKPoZuc+xJK996n7XRhSFjDDdHlaMfB4xiloA=;
	b=kM4z9IZMCNku34shNLJESHkoJ1un1xMcI7f9YTa0kJTc3BpfGs+j56rKCuwB8Sdyuh1O
	 llQiNB39+0YV5WxUKGR17xM4CRCTSoowdASkEp7czUM7+URcNhbp8kt0aqtQlDr1gJr/i
	 mEUpMgOhr/l6JJ2WeouqCUP/lLnEH+1rNKK0+F4LelLhGYVoL2166GUu9BRgNeLQDrTt4
	 1UOyJzH20RP3tGtPr+YIo4Rm++YS+e9YKtHbzG33FmmEw+24YMZZccSynp/le/rjkIT8W
	 EchblhgSqFnokmBUQ0VjNc6EMb/uA3avMBOO/BEcA4bgi8JUmJW6g/Y9ff6J+hEblVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796045504;
	bh=aCdU/mrKPoZuc+xJK996n7XRhSFjDDdHlaMfB4xiloA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TaN0ElTViwB9qyIe1x5kK7TVBCmDcpHHT2l53dSC5ISUnrbaQukky/1BbwViC2pci
	 KRZH70sHyKhQzeDQ/cWK2wIb6R1trsqbgfb22zY2jbLmvWJse2RZP2fD0wXFm2sUU8
	 mTp6LtBlG8oT0OVPWz9985R/6/94oBFMsYFtvfmHsfZS8oXdHUVjEZUugWHYBQKjtc
	 f4zUrUnFsdfhe7fbGE2bmV4G3tpSA+L7PV/REBwPw1qdqVnuWnFyM/iA93V6ZbnSdC
	 zqcmMfGeGofx7a/QZ2zJJGPd/nMbwnGCbGXy83riZkKmOhM+lkGcCLg3AQe8A473TN
	 /Mj+xqoxaoacQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58B1360721;
	Mon, 30 Nov 2026 13:31:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 64F5249D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:31:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A629401E0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:31:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id caYCDgPJ-Ofk for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 13:31:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 325F240180
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::203"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::203; helo=mout-b-203.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=dMZBlW4n
Received: from mout-b-203.mailbox.org (mout-b-203.mailbox.org
 [IPv6:2001:67c:2050:102:465::203])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 325F240180
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 13:31:40 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA512) (No client certificate requested)
 by mout-b-203.mailbox.org (Postfix) with ESMTPS id 4jdQ0R5KkJzLlnB;
 Mon, 30 Nov 2026 14:31:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796045495;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=aCdU/mrKPoZuc+xJK996n7XRhSFjDDdHlaMfB4xiloA=;
 b=dMZBlW4n2r1wjzjGvLABGsV5qhBBpbv8oVYnOhTy9R1bxAj+gv9bShpfeIIAGnpsIVgoQh
 d6jCd9+AXQvXTxjLCnAed32Aumjf08AzsUi/ETESq5H6bN6rIc3pbe0yW1HZkcsZtDp83p
 bNyLhF74ypDHZ++m4I5b7XmJ3khZf8aS9Fau9jFTxHx0Bm3BHLKnY93rwwe3ay4nBk93Op
 QYGv8oW7Q5U72BqTc39ArONchTz7vr5Yr1yOxQk+IWO9EAp+hr9V44LVUYsonqCt3ctzIl
 eqRz+UqFPfdEynKgUCIQruvG2zRiH2zQ9Txh6k/vv0M3x8NCuxHNZlP/o4WuVQ==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
Message-ID: <5467d7a7-5415-41c8-81c3-d7c948f5adb3@mandelbit.com>
Date: Mon, 30 Nov 2026 14:31:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v5 0/6] igb: fix runtime PM resume issues
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org, Tony Nguyen
 <anthony.l.nguyen@intel.com>, Przemek Kitszel
 <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Heiner Kallweit <hkallweit1@gmail.com>, Joe Damato <joe@dama.to>,
 Sven Auhagen <sven.auhagen@voleatech.de>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, bpf@vger.kernel.org
References: <20261124235723.1135808-1-antonio@mandelbit.com>
 <5k4igk5etdbmaweimm5ams44kwe3vzcqjmnck6a2w2iyhsfsvd@ianca2g23kva>
Content-Language: en-US
From: Antonio Quartulli <antonio@mandelbit.com>
Organization: Mandelbit SRL
In-Reply-To: <5k4igk5etdbmaweimm5ams44kwe3vzcqjmnck6a2w2iyhsfsvd@ianca2g23kva>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 4jdQ0R5KkJzLlnB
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 28/11/2026 14:32, Janis Edvarts Lacis wrote:
> Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Thanks a lot for the review, Janis.

However, it seems that sashiko-kung-foo has identified some 
non-negligible corner cases which may be better fixing (especially on 
patch 5).

I'll check them all out and spin v6.

Regards,

-- 
Antonio Quartulli

CEO and Co-Founder
Mandelbit Srl
https://www.mandelbit.com

