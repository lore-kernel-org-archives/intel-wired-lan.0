Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4ED606A689
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 15:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=leEnSctS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+tgyPKx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 315E38070E;
	Sat,  2 Jan 2027 15:41:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BYC-pKGBZ5TO; Sat,  2 Jan 2027 15:41:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 74EBE80715
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798904511;
	b=RqMcaLpnkSsRgeLTc7rokyeGa6xiyLM9RuXUhr1lYGWf7VwZ6Tn43Liw8+Yf0m8A7HBE
	 q50B5iSb0DjSyWTg/+XDGaL97oB/7rbiGECqIoO7LVC8lbCUfKf4USqX0SV88ZsOJCAAE
	 i7hFIF/JkFj9NJryrbxhsiQ/JZ0GpaA3U9KQJiPJKItTqjN4rWti2cQWoOMHNmDyjFi4W
	 9lFnFHb9rzkdnW5BhWCdmDhR8imgbDA+tmpWpl/jE9GTZmOrqqGi8gA2WilD87MBs7ZXD
	 4M1P/+gW9Jj43Yg7Yzu35/Mjk+ICuNS9GUpYS50arsKCSYPWlxdopZ/zVLSR08b7rMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798904511;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=IlSOXt/rLwHP1NJBTUBOUMXAPHOvkYXibq+9gZhvKl0=;
	b=QlXaEk3iFdle4796ZoS5HRHlOSMjub1nam7WvXUVIBYZOzsRxfEZ/InEqEE7vbXMwZJF
	 +6FWzWsKBZby2g3ij1/FKk3YRxtcZiWRkKHFyYx1ralatlOX/DG8dF266Hu386KExKMtx
	 ibItWybSOwybe0GFRvNFKyVYYQOOMgnX+bBpzMwmWPtBV0aNmbhjtn8tPxJBbnynsbala
	 wXdTwg87SQOll4Ae0DC5Z0AkWxOHxTOOPK7+5FWBcpl+noldVVUqXk2VnwSS4PTodIdQP
	 XRAAuo7FIhMOsqBL35Mrtre8WK4I/G2IWcLsi4W4g6MYKUfagKeLXB35kVWOUInhVPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798904511;
	bh=IlSOXt/rLwHP1NJBTUBOUMXAPHOvkYXibq+9gZhvKl0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=leEnSctSCzzhE7ckM/892bXBgxilgGQ1pN7XWidRjUIhTIpbDYupPsMaTEr//zSpz
	 b9wXcz81Q2i156ri/T3YccsoZrLRjIlVvTk6dKSgCOUy01KJIao7XgMy6SC7QGX/yI
	 d5KbMuDVY13Sf2SEmy2xY5IKSkySZRLML/utTrzRe425LczivqWwTyHd3TZ8uBt0ND
	 x4U2wTdmaa/bddv6yGGkbN4YpsBKLWzPKIPnbORLvFhDorXjOikY33/2tlJqkSMztX
	 WLodPZhSIrtLROKC0e1So5LMHIUMg3h8fQOX79B81S3gRFR3xUkbWNvS+lLaOjYQG3
	 /zy5DzpkjoK6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 74EBE80715;
	Sat,  2 Jan 2027 15:41:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 246A3DC7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 15:41:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 15A9E40081
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 15:41:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yCd6l0p7uFQC for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 15:41:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2977640073
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=G+tgyPKx
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2977640073
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 15:41:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5DF8941502;
 Sat,  2 Jan 2027 15:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7DE1F000C4;
 Sat,  2 Jan 2027 15:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798904508;
 bh=IlSOXt/rLwHP1NJBTUBOUMXAPHOvkYXibq+9gZhvKl0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=G+tgyPKxo06xXXPUZaDltl19KBJL0puJOb5qqd/RDMHs/aTvtJToUeu5iPm7Mj3po
 J5nrX5v6J5r0KeNGr5wlZGQKnNgrD5+jLZue13DPWtt+Gag7TWtnka9U8KAtT0bEek
 GbqRkI/p9cRYQ0WJ6+nUk/zhHuaf0j5NHcYRlR0hIwhj4fNGYnpDWZbM20Q7dWULOD
 716FnUvgXP4Uvfh6KCti8GVaiz0JohvQCyL+bNopmzqVRg4KWEsW3kE7xvPtEHb6+n
 T5yNNy137pUX/19r41Lvo56peGDcmQCxrYu35TvYE3TA4NjfPwgL9xdRlgYZDUfCvA
 rarucrS5QV+SQ==
Message-ID: <sashiko-outbox-295585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 1/2] ixgbe: do not handle VF IPsec requests
 without IPsec support
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20270101154101.574462-2-omermetekaya0@gmail.com>
References: <20270101154101.574462-1-omermetekaya0@gmail.com>
 <20270101154101.574462-2-omermetekaya0@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 15:41:47 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ixgbe: inaccurate commit message claim about other
  adapter->ipsec users
--

commit acff795adad77d5dca7cec05cba6b36f1a263f2d
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

ixgbe: do not handle VF IPsec requests without IPsec support

This commit adds early NULL checks for adapter->ipsec in
ixgbe_ipsec_vf_add_sa() and ixgbe_ipsec_vf_del_sa(), returning -EOPNOTSUPP
when IPsec support is not initialized.

> Return early in both functions, like ixgbe_ipsec_vf_clear() does. The oth=
er
> users of adapter->ipsec are only reached after an SA was added or with the
> engine running.

[Severity: Low]
Is this claim about the other users of adapter->ipsec accurate?

ixgbe_xmit_frame_ring() calls ixgbe_ipsec_tx() whenever xfrm_offload(skb) is
non-NULL.

Because validate_xmit_xfrm() preserves sec_path for XFRM_DEV_OFFLOAD_IN skb=
s,
an inbound IPsec packet offloaded on another NIC and bridged or forwarded o=
ut
through ixgbe can reach ixgbe_ipsec_tx() with adapter->ipsec =3D=3D NULL, w=
ithout
any SA added or the IPsec engine running on the ixgbe device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101154101.5744=
62-1-omermetekaya0@gmail.com?part=3D1
