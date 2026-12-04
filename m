Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73573606A322
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=e1p9KuFk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFS6NYPP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B74740E36;
	Fri,  4 Dec 2026 14:08:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B7CYQ9nWgZ3G; Fri,  4 Dec 2026 14:08:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F17640E3A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796393290;
	b=tZug3Fc1njsqjC/GBy35ow58wAJ/HflHaTlmCJTi0u3Jqojhrf7fXaswe6xbw2t5yoWI
	 jADFi6zk8bNp8nX+aQHI3Ims59dn+030h2Dhwj5MaR4Lasxveaev9YI/u30X+IzDWfEUE
	 zApvHaISRVLmtDaSHfFBFXvDkPds04BbNkfe9JigLZcnvBAgTG7clHViYc1phIKxoPafp
	 OUvy2YxJWkhnPAT2Qj+2QXr0AvjBiaTuNjeNj1RiYG+dFiJv9Q9WsvHLjrBjcYfDftggL
	 OKEz6EiPtd7lgfrUR3KSAGSnu8D4+UAwxCY5wn5eytmibq7kzz+qx5BSab2qLCoN6+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AihTM8t/C3o1CgHlU4ssqaxYz709m8K7nWvpXOb89Xs=;
	b=UtnlQjY/kXLCjks7OefWfsneteOu7UUz4pjXt2UswNNN5a147x9v/JPe9qm+qg5yp6xW
	 uJGceQEMtxUhWtP9a846yUqUH8c/MHRW2r6SeJ9bVfoXDRkefsau3vmmYOYpgAB35kjKV
	 AybJZrM5KYdjdEIDXpilmqM+NfqLLBA+KaD6sFZ1Jsq4ji9V6juCQx9qXaSNOE4NnSiW/
	 J4Kld3Xo24NryzBZeZ3+jGVDEv0sA5MVWLh0WYO7T3iXlwfTmpuWT0e5cHa2oxphwdbQE
	 EersVSR9SRxm/dlPAbFA92gh089mXPd63kiRyix3+SG+ZbFrWUTsZW7NRLdw/pWSnjA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796393290;
	bh=AihTM8t/C3o1CgHlU4ssqaxYz709m8K7nWvpXOb89Xs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e1p9KuFkSkXwTUxEbje2/uR41PjzfmGXxUoH0yv8+py0JElp/Xl2CrpzPN8HgW+x9
	 qGY4i5kiNwtnzio/+gPj14BMygMaJr2kQKmuQ9J79aJp1PIWjT5keor7maLafBjztH
	 wvX5LvE0RAhFyZqAKwJYN5UHlqeGi6idoPWLBXUI9qxuR8kdUOf9UP+enp4q3zUY9B
	 L815SnSlFqbrnUNI9WvTrMiuoWTeVLL2wK+qOZoYmLX3BL1U3QbvQ2sR1hPGhXhQRN
	 g4ADWF5MmYom+VNujOJm+2/Gm5gqs9S1WLdAYWwer43vHVZsGm5I/tUMK+JONorVf4
	 yap6h5FO7O01A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F17640E3A;
	Fri,  4 Dec 2026 14:08:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A11F5E0
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:08:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 92DCC400A7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:08:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h27zx6tiRy63 for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:08:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C29FF40048
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=oFS6NYPP
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C29FF40048
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:08:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B026960D17;
 Fri,  4 Dec 2026 14:08:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1831F00935;
 Fri,  4 Dec 2026 14:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796393286;
 bh=AihTM8t/C3o1CgHlU4ssqaxYz709m8K7nWvpXOb89Xs=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=oFS6NYPPEq7QyiLOzOtDZeJXtVgbYt4BeiAFo+rOHfd/nZQYaMzwqmjQ5JvZtPs7w
 Tbm5mk0JKJO2IzrclA2NzddnwdfJfZy7IGisvQpi3rw0VQwLl0ETCU6EIRS5LECQnj
 tGVe+O1CsQHyLthHqLOh+8vmYTu5i+dw7icwgz5Fpa6LqAo1RoTPPR/AlYRNm0fSOm
 UAp9oJu5hyEqsaYkE6ixJiU/ScUJE1OBM5BRV8maE8Xci/Ip72vYULlXDcLrmXYAex
 jRuPgCepfNt9rz7oKEKxRUvJbBEr22mFHV7I8/rLaJwPYAkoTjkiHnxfZGeUVlV9xt
 EciKZ8wa5TVVg==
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
Subject: Re: [PATCH net v3 1/4] libeth: xsk: Count each XDP_TX buffer on its
 own
In-Reply-To: <179638077454.3146.35797073950689629@kernel.org>
References: <20261203095647.3448925-2-bjorn@kernel.org>
 <179638077454.3146.35797073950689629@kernel.org>
Date: Fri, 04 Dec 2026 15:08:02 +0100
Message-ID: <877bhp16m5.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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

> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [High] The in-flight XDP_TX count uses opposite signs on the two sides,
>   so this patch does not fix the count it is meant to fix.

Sigh... OK, I'm convinced. :-) See below.

> [Severity: Low]
> This isn't a bug, but should the message mention another trigger? It needs
> no userspace action and was reachable before this patch: a multi-buffer
> XSk XDP_TX frame that is only partly sent when the XDPSQ ring is full.

[...]

> Could the message describe this path, since normal load can reach it?

Ok

> [Severity: High]
> Does this decrement move the idpf in-flight count the wrong way?

[...]

> Should this fix change the sign on one side, either in the libeth
> completion code or in the idpf consumers? No later patch in the series
> appears to touch include/net/libeth/ or drivers/net/ethernet/intel/idpf/.

In v1 I said the sign was an older bug and that a fix was outside this
series. But this patch only does what it says once the sign is right,
and the two changes touch the same lines, so splitting them just means
that whichever lands second has to flip the other one.

So I'll add the sign fix as patch 1. libeth then counts completed
buffers up, like its kernel-doc says, and this patch does cp->xdp_tx++.
idpf is the only user, and it only reads the count on XSk queues. I
don't have idpf hardware, so patch 1 is build-tested only.

I hope Olek can help me out here.


Bj=C3=B6rn

pw-bot: cr

