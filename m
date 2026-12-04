Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF5D606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=iD2liyBn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSCSeix0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D92E361BC4;
	Fri,  4 Dec 2026 14:09:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ARuxN6HkmrGA; Fri,  4 Dec 2026 14:09:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5038661772
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796393365;
	b=LVxVTAkFnCCwKwWE4nVOa1332IIGT0QdX8kHiquyN1+5Ao73bK9hSSvpiXIBEA0ubm8+
	 7h6ZIR0O/hDozOwKJdh6B5Xx/i+R0LkRfY+QeC/efpQchNctISQVk04DjMN14zx9hxwPX
	 11QY42IhQYn0vUNMWo6qlBKMQrSFnpj8hDoIP7hcT/NIwgaen3QJRijOpPqoKbjCU/RuT
	 UMUCidXYp9xn+kakGehGapYhFit1NNjMQi+gQ4kJ231OYkWZUiu411ebrHA2jlFeNjE19
	 hycCA5ueO+n3Ne92ujDlvJmLmqFJgsuawv5RgPOtVRY9pVJtXZ58m6+uL/cWeWjF9Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=7JIe9qooc/lfO/4+NeChm4Loli//sQ6SswidSg9qXlc=;
	b=MEH7K0K4Q7iPxwaJJ4qDC5raChTmJ7JTHPof9c8vfPrVtheVLY23HSopwtpxA3VVD/Wm
	 xlWuvWV+IIDASZS57aIdCER9gcqUhG6sflZqb2MaYqnIUQo667/+K2rCQ7yTWYE21UJyr
	 7zfsBuPtLZWUybeupAoYCipXJ363fmX/Py6QEmqRX6W7l9wKqMmed+k7TGktkpMNyhdkS
	 AJBJJgntFDbpXK1eDgCfnOVReSke0+BddjCPRrGrt188ALrPtQalbYNS0M4bLpKqdWxeS
	 3qk+Cqi5rkQaAClWM8HpMllNmgWW8HaTCEDTxxwXzjCyg4SI8AtiUm76e2LIqDI+M8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796393365;
	bh=7JIe9qooc/lfO/4+NeChm4Loli//sQ6SswidSg9qXlc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iD2liyBnsYzFLwHzH0TTczDrfnqaUJHY/wHoYCWhmX4IB0EM8+20icyIJVSSBfB8K
	 Nkxp2XcmMP+ruMLxmGU9gQ/haPOfnPE7lj+GDD6jOcYIhBF1Yt6Gq4k4vEUn4z+GFk
	 aF/A7A1BbsW8CUqDfgQYzpPc6LNAhNm/3OgHL3C+MdWHQLh/Y7gCrTGjb/3sNCmDIx
	 d+tjpVPl9zP2hNHiY/1oGPxdixhuBi5o2RmqYnl4OI820OiPk9/NQI7f5MD/MwL1Bd
	 1kMP94b2/oyi7r2Y7wV2WTfkMzrA27DqiHhJvEIsYgnBkjJ3b1g7ZYvcqNknYZIbjb
	 Ty1jz59GYifIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5038661772;
	Fri,  4 Dec 2026 14:09:25 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F0EE59D5
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:09:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E324E400A7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:09:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xh0hhutI5yql for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:09:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 56F5B40048
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=iSCSeix0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56F5B40048
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:09:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AA6AD60D17;
 Fri,  4 Dec 2026 14:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B09BA1F000C2;
 Fri,  4 Dec 2026 14:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796393361;
 bh=7JIe9qooc/lfO/4+NeChm4Loli//sQ6SswidSg9qXlc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=iSCSeix0dayZXmiO50GpZBOc7M29EwOy5f+bJhqOFUzOUWXSwN1KCxeY+//xmBYR/
 aWfk9bd/bPPv+L38eEBJXX2JpJlNJ1H/osrItE98rz+Xe+7R+/x7D7qb3A71+5MGQ6
 jAGQ/fkojGPhsRJl3Fp+oJoYpgyOsuFmCKgO3qqdvlYADO5IaoTHcjnfdqUtxrp+DZ
 2AQLWM3z+MtakZvmjhxIzoa1Ufgm9/IDOJbaxyw+vBYTj0Te4/AR5/35uvjG2lFk9M
 a9AEaqlzCvrIHs85/kWqhTyIMIs/mNjWUu6haYjCXU0lT1fFpeuzPoXJKmsaN4bszT
 ZYiafLUMXMaVA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de
Subject: Re: [PATCH net v3 2/4] xdp: Size zero-copy skbs from the data, not
 the frame size
In-Reply-To: <179638077683.3146.7227826095174306078@kernel.org>
References: <20261203095647.3448925-3-bjorn@kernel.org>
 <179638077683.3146.7227826095174306078@kernel.org>
Date: Fri, 04 Dec 2026 15:09:18 +0100
Message-ID: <87zeulyw6p.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> Is "up to 48 bytes" the real upper bound, or only the overflow for this
> example?

[...]

> Could the commit message give the worst case as the whole shared info
> rather than 48 bytes? The code change closes the whole overflow. Only the
> stated impact looks understated.

Fair enough, I'll tweak, since a v4 is coming.
