Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522E3606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 13:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FMqqBLw5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMhcmM6m
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3402E804EB;
	Sun, 27 Dec 2026 13:31:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ncnh7OAUK70h; Sun, 27 Dec 2026 13:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6900D80558
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798378311;
	b=RpWklUQ/SzciavkluWvSf+AZhWX99d6S58MzoH6CGg2A3sCTEHyY7UFw7N9LAj4WCF89
	 Faz1uJ+pFD9YGlXH2OFOjD1hG0uW1AgiJ+fR736Dd9BVwmMHkrR+q8dn52SmtHIjFnO1e
	 EFkwh/c1LbqmPTrfUKZBUArVWpPoYx+gs1wDs+bbpff4LJaa7wazPgzjRr0wa1UbRHziS
	 6MMlmJdmxbf9wsmbibbx5Ty4VziFLQNRgMEgEAdFm6lCCEe8qFxTpDuErQHml0GjcnUB8
	 8+2t6GZtl3sinTAkS6jX3g/yPsc40plcn9juYc8Fi/HDDEIZI9OVsbQndkvaICAxAOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798378311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AAdo+IT6wCABLqkXyqM0Otp/ccbJWhYFJjk3/1Pae4c=;
	b=OuM3SmeqH7wGYglMGFMkpw+qckw29EC0nzvooNxUAtczwjO2uT7edAYSKvHSC/A1T/2R
	 uSuzDtyp34ugMTsdiU5YP5Yt9N39JLFoQjlTmhxCWYgcymZOOyMgc9GlsLqhjjUx9BErw
	 Pw6Gz3fm8c20JsZdrLnPVg92VXvxSAzNgGVru2B+DiVJsuPj8O9tomQPaLtcz5Wsfov7h
	 HoHreYb0KsyiI+ok9+SqQrDCHBNIzCNZ3RVu7D4c4KzwZYZy0SFKU2R2ywU9bIdN8Vf8x
	 8bhLVqfMzDTxSGCEMwlR2lHm3zqVNCE8/xeXv++S/JcaqSOnupjspIrIi16dsZU8T0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMhcmM6m;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798378311;
	bh=AAdo+IT6wCABLqkXyqM0Otp/ccbJWhYFJjk3/1Pae4c=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FMqqBLw5cebwuf6lfrCfJ7gV+KVgXjhm9nr4K9bpfBYCuuZKxMWfuZUdr3mh8DzZP
	 t6v5v7Jjf5FUDpmK+V+cQ6PR71suVrIZFjM5i8BNdmuIF+t/nuOOPtx8L0kFxA2Qk4
	 Qgg9bFUg/Dq1xZ3r+Xt6hWlA/TmmVVtnatBztabf7QODfDM1cV+pDieco8msQEUMiF
	 xR7wTpRgQxHH/w4j/4qZGpHnXAqKBaSw2cqbFexrRCcbjjyj6jib+hooMCprI8etad
	 iGKah2aUGK4uwIXIshmQ8bGF9tuQj7GYjy1LnwBfx+Umf77WuN6ui/Bc62brGsUunR
	 86Zx7JgfOX9ig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6900D80558;
	Sun, 27 Dec 2026 13:31:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DFA375
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 13:20:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2A9FB806BC
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 13:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QHEGnGTtHeni for <intel-wired-lan@lists.osuosl.org>;
 Sat, 26 Dec 2026 13:20:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 573B080AD1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::92e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::92e; helo=mail-ua1-x92e.google.com;
 envelope-from=sonunix@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GMhcmM6m
Received: from mail-ua1-x92e.google.com (mail-ua1-x92e.google.com
 [IPv6:2607:f8b0:4864:20::92e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 573B080AD1
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 13:20:07 +0000 (UTC)
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-9a3703e7e96so2080917241.1
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 05:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798291207; x=1798896007; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=i8ZyZFFBHvpZKIoZYV7+zg4MZ6u08s2/VuhwrDoCVik=;
 b=GMhcmM6m7Uw2dA2pA1Xx8oKvVVdFndbv+PH52cLV7t4j36XvSrGplnvXwOdJB3d4nJ
 o+iUyV8fBsi4osasUvG57X72I1o71gNHCKAckUBIItZk/gqcPwuvRGDmS/whebIFxl9r
 EAaNhDWq4umkbhuC52rG9SfO8wdyl6PUDd5ycet6Gl4eok8Gefzbh7zLRFeKzpl6hNxi
 mhT2DjV4xFwFC1Wyeiewd5A0z7oX1ecLyfydNtXPHSFP5djU1P6CzDFcAi6Mu9RnhzPK
 pzJJ0WFegqYriMmCnE7cR/mI/ZZea+7dcxrnRdcytPJZM1O4eo8puffWXfnfAZy+f8re
 mZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798291207; x=1798896007;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=i8ZyZFFBHvpZKIoZYV7+zg4MZ6u08s2/VuhwrDoCVik=;
 b=NN1ArQxgIJbEqHFfO+UmtgrTJUfqgt3Drpk3kd0w3a0SrFLv6cPYkal4xCU6QW+wUo
 sb5v8DzOeY4LTbk9KwtUq+Hg8H5H2PoVRBIGPRCi1SJR9zm1GaDWfosdab//Ck6y6qLu
 kDabnqRTPpFuyBFiMtiiJE7i3OTYURdZ2fVKDSwEdeSDVOcoE6msaXK+X/FK5+p+xQp4
 h8nVmJNPOK6Tm+KMrIwFD4t2wl0SGh5jV401eBTR05k9ZgY+vfLiecQGOpKJAjxWjH46
 ilfzDD4EAonUtnLSn5m8dWHEMmJL1t4aSx8Mvvmu9KY6SyHV98IDCB1++5DM7JQ6GWd1
 MjHg==
X-Forwarded-Encrypted: i=1;
 AL+hErFw6qP8ZacSWik9ovxJmbz2aYBdA3MIwF2Py5ABZ/Jyq1B0fRsIQSnoNTu41adRK7jcWM+LfYqkyS6wv0SBzBw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE5w7cUVQk7P6TvVSUXR+owH75lsaDGZbWtqx6K4oabRmo1Ja7o
 qgrFBeBGyTWCyA/8belUzG0JMCkAWdsTp5SAXcrq0dXU1KSALRU5yeHZNC03BJSutszKib6q1Uv
 ilsdUhzr+L8SRUvd6bFAyqCWbj1CHmVw=
X-Gm-Gg: AZFdTZeVRcou2yocwbxnClKC0pkPunRKWyvrcqgeNHQ8VIKiGdo83wthMXtkp8h0JlR
 iWDRcYfvefegFLrPRepQEWM9uC/9ZOv3e2z+dxr85H41dlb39teNB4jPZ9KF2VxaaLuMJotEHnA
 icDbGSP4bqfoqGISXBLWi6/5WGqahHaKpPFNrkdrgKmg58qD32JChy1LUBgN47pKRKpkbAxoyfl
 GB1hZJBFHnics3vIZ3Es0mTso6kLvu+B8qx5iujbVkc99RtFVXCoLeshYi+uIAe5EeNG4tPFVZK
 HfyTauXIqTCBE8SD0BvC45gT5R+AwC3S165uphDu3IBdSldIoBGP6AuHj0ZNR9X3hgGmF3+b9wc
 hQ8i2dzGxdaJtM9VVWlELa8sPyBDcC+Uhu2T8NFDDTiCCPVmI1x6r4jNu
X-Received: by 2002:a05:6102:374a:b0:7c3:7286:c291 with SMTP id
 ada2fe7eead31-7ddc005951amr5260531137.19.1798291206586; Sat, 26 Dec 2026
 05:20:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226032603.36997-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261226032603.36997-1-danishkhateeb03@gmail.com>
From: Phan Son <sonunix@gmail.com>
Date: Sat, 26 Dec 2026 20:19:55 +0700
X-Gm-Features: Aa3M54qABxH5Ng9iydfum0365PU3iRgsSktC47exRi-npiZ7aVKES3HvetZfEB4
Message-ID: <CAMTpurDWN4wYo-9EHCQuPt_rTekTJFxOZrBFuLxNzpXtEcdSAA@mail.gmail.com>
Subject: Re: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: danishkhateeb03@gmail.com
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
 gal@nvidia.com, alice.kernel@fastmail.im, alexanderduyck@fb.com, 
 daniel.zahka@gmail.com, anthony.l.nguyen@intel.com, kernel-team@meta.com, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000926d1e0663894cff"
X-Mailman-Approved-At: Sun, 27 Dec 2026 13:31:48 +0000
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000926d1e0663894cff
Content-Type: multipart/alternative; boundary="000000000000926d1c0663894cfd"

--000000000000926d1c0663894cfd
Content-Type: text/plain; charset="UTF-8"

Hi Danish,


> Son: Thanks for testing v1. The code has changed, so I didn't add your
> Tested-by. Could you test this version too?

I tested v2 on the same ixgbe host, as a port to 7.0.14. It fixes the
problem, but on 7.0.14 it also needs 335a0378a755 ("net: gso: clear the
GSO state of the last output segment"). Without that commit, v2 breaks
the short last segment.

Why 7.0.y needs 335a0378a755
- v2 checks SKB_GSO_PARTIAL in gso_type to decide if uh->len is one
segment. In 7.0.14, skb_segment() only clears gso_size on a tail of one
MSS or less and leaves gso_type set, so the tail gets the uh->len of a
full segment. On the wire a 700 byte tail has length 1208, not 708.
- Your base commit has 335a0378a755. The current 7.0.y, 6.18.y and 6.12.y
branches do not, so with Cc: stable it probably has to be listed as a
prerequisite. v1 used skb_is_gso() there and did not have this problem.

Setup
- Same as for v1: Intel X520, ixgbe, Proxmox VE 7.0.14-31-pve, UDP_SEGMENT
with 1200 byte segments, 150 sends and 825 packets per case, half of the
sends with a 700 byte tail. Captured on a second host, every UDP length
and checksum on every layer is verified.
- Port: only the net/ipv4/udp_offload.c part, same logic, with
uh->len = htons(newlen) because udp_set_len_short() is not in 7.0.14.
The port is attached. mpnic was not tested.

Results (packets with a wrong UDP length or checksum / packets on the wire)

7.0.14 +v2 +v2 +335a
VXLAN noudpcsum, NIC segments 750/825 75/825 0/825
VXLAN noudpcsum, USO off (1) 0/825 0/825 0/825
VXLAN udpcsum, NIC segments 750/825 75/825 0/825
VXLAN udpcsum, USO off (1) 0/825 0/825 0/825
VXLAN, single datagrams, no GSO 0/825 0/825 0/825
VXLAN, tx checksum offload off 0/825 0/825 0/825
VXLAN over IPv6, no outer checksum 750/825 75/825 0/825
VXLAN over IPv6, outer checksum 750/825 75/825 0/825
VXLAN, inner IPv6 750/825 75/825 0/825
netns, veth, bridge, VXLAN 750/825 75/825 0/825
tap with virtio_net_hdr, bridge,
VXLAN (what a VM sends) 750/825 75/825 0/825
VXLAN in VXLAN, noudpcsum (2) 750/825 75/825 0/825
VXLAN in VXLAN, udpcsum (2) 750/825 75/825 0/825
TCP from the tap over VXLAN 0/825 0/825 0/825
TCP, inner IPv6, NIC segments 0/825 0/825 0/825

(1) tx-udp-segmentation off on the VXLAN device
(2) tx-gso-partial and tx-udp_tnl-*segmentation on for the outer VXLAN
device. With the defaults it is segmented in software and is correct
on all three kernels.

- All 75 bad packets with v2 alone are the 700 byte tails.
- v2 + 335a0378a755 was measured in two complete runs, v2 alone in one.
Back on the unfixed kernel the 750/825 returned.
- In the affected cases the NIC still segments: 225 frames handed to the
driver become 825 packets on the wire.

One case I could not confirm: VXLAN in VXLAN over veth between two local
netns, with the offloads in (2) on. Datagrams received out of 825: 75 on
7.0.14, 0 with v2 alone, 75 with v2 + 335a0378a755. The receiver drops
them because __udp_gso_segment() returns -EINVAL from udp_queue_rcv_skb().
You see all of them arrive on net, so 7.0.y may miss something else there.
I did not look further.

Not tested: net itself, mpnic, the frag_list and over 64K cases, a real
VM, and GRE.

Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14 with
335a0378a755

An LLM was used to help with the port, the measurements and this mail.

Thanks,
Son

On Sat, Dec 26, 2026 10:26 AM, Danish Khateeb <danishkhateeb03@gmail.com>
wrote:

> UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
> wrong checksum and get dropped. The reporter sees this with QUIC from a
> VM on a host with an ixgbe NIC.
>
> The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
> to cover the whole skb, like for TCP. Since the commits below it only
> covers one segment. Intel NICs and fbnic then send a wrong inner
> checksum. For NICs that calculate that one themselves, the outer
> checksum is wrong.
>
> Cover the whole skb again, and use skb->len for the old length, since
> uh->len can be the length of one segment. This also fixes nested
> tunnels, and packets over 64K.
>
> Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
> length for other GSO skbs. mpnic relies on the changed checksum, so
> adjust it too.
>
> Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in
> __udp_gso_segment")
> Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
> Reported-by: Phan Son <sonunix@gmail.com>
> Closes:
> https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     v2:
>     - Always use skb->len for the old length, as suggested by Gal. This
> fixes
>       nested tunnels.
>     - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the
> checksums
>       of packets that are split because of their frag_list and then
> segmented
>       again in software. Found by Sashiko.
>     - Use 32 bit lengths for the checksum, for packets over 64K. Found by
>       Sashiko.
>
>     v1:
> https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
>
>     Gal: I didn't mean nested tunnels in the v1 notes, but VXLAN packets
> that
>     a device passes on after GSO_PARTIAL, and that are then segmented
> again in
>     software. Their outer checksum is still wrong, with and without this
>     patch. I only saw that with a test driver.
>
>     Son: Thanks for testing v1. The code has changed, so I didn't add your
>     Tested-by. Could you test this version too?
>
>     Tested with KASAN and igb in QEMU, changed to segment like the 82576
>     datasheet describes. UDP GSO with 1200 byte segments, 2490 packets
> each:
>     - VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns
> over
>       VXLAN: all arrive, also when the NIC ignores the inner checksum from
> the
>       driver.
>     - VXLAN in VXLAN over veth, with tx-gso-partial on: 120 arrive before,
> all
>       after.
>     TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
>
>     The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic
> and
>     mpnic prepare is correct in all five. I tested the frag_list and over
> 64K
>     cases with skbs built in a test module.
>
>     The mpnic part is only needed since its UDP segmentation offload was
>     added (6617d7ba6ea8), so stable kernels don't need it.
>
>     An LLM was used to help with this patch.
>
>  drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++---
>  net/ipv4/udp_offload.c                       | 23 +++++++++++++++-----
>  2 files changed, 21 insertions(+), 9 deletions(-)
>
> diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> index c5b606e39090..b3ec16421b80 100644
> --- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> +++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
> @@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff
> *skb, __le64 *meta,
>         struct skb_shared_info *shinfo;
>         unsigned int l4len, hdrlen;
>         unsigned char *l4hdr;
> +       __be16 payload_len;
>
>         if (skb_cow_head(skb, 0))
>                 return true;
>
>         shinfo = skb_shinfo(skb);
>         l4hdr = skb_checksum_start(skb);
> +       payload_len = cpu_to_be16(skb->len -
> skb_checksum_start_offset(skb));
>
>         if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
>                 struct tcphdr *tcph = (struct tcphdr *)l4hdr;
> -               __be16 payload_len;
>
>                 l4len = __tcp_hdrlen(tcph);
> -               payload_len = cpu_to_be16(skb->len -
> -                                         skb_checksum_start_offset(skb));
>                 csum_replace_by_diff(&tcph->check, (__force
> __wsum)payload_len);
>         } else {
>                 struct udphdr *udph = (struct udphdr *)l4hdr;
>
>                 l4len = sizeof(*udph);
> -               csum_replace_by_diff(&udph->check, (__force
> __wsum)udph->len);
> +               csum_replace_by_diff(&udph->check, (__force
> __wsum)payload_len);
>         }
>
>         *meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
> diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
> index 8c77f6f95fb1..efd69bf2836a 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>         unsigned int sum_truesize = 0;
>         struct sk_buff *segs, *seg;
>         struct udphdr *uh;
> -       unsigned int mss;
> +       unsigned int mss, len;
>         bool copy_dtor;
> +       __wsum partial;
>         __sum16 check;
>         int ret = 0;
>         u16 newlen;
> @@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>                                                   ip_hdr(gso_skb)->daddr,
> 0);
>         }
>
> +       /* The checksum covers the whole skb, but after GSO_PARTIAL,
> uh->len is
> +        * the length of one segment.
> +        */
> +       partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
> +                          (__force __wsum)htonl(gso_skb->len));
> +
>         skb_pull(gso_skb, sizeof(*uh));
>
>         /* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>
>         /* compute checksum adjustment based on old length versus new */
>         newlen = sizeof(*uh) + mss;
> -       check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +       if (skb_is_gso(segs))
> +               mss *= skb_shinfo(segs)->gso_segs;
> +       len = sizeof(*uh) + mss;
> +       if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
> +               newlen = len;
> +       check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
>
>         for (;;) {
>                 if (copy_dtor) {
> @@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>         /* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>          * segment may not be full MSS, account for that in the checksum
>          */
> -       if (!skb_is_gso(seg))
> -               newlen = skb_tail_pointer(seg) - skb_transport_header(seg)
> + seg->data_len;
> -       check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +       len = skb_tail_pointer(seg) - skb_transport_header(seg) +
> seg->data_len;
> +       if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
> +               newlen = len;
> +       check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
>
>         udp_set_len_short(uh, newlen);
>         uh->check = check;
>
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
> --
> 2.98.0
>
>

--000000000000926d1c0663894cfd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"auto">Hi Danish,</div></div></div><div><br><br>&gt; S=
on: Thanks for testing v1. The code has changed, so I didn&#39;t add your<b=
r>&gt; Tested-by. Could you test this version too?<br><br></div><div>I test=
ed v2 on the same ixgbe host, as a port to 7.0.14. It fixes the<br>problem,=
 but on 7.0.14 it also needs 335a0378a755 (&quot;net: gso: clear the<br>GSO=
 state of the last output segment&quot;). Without that commit, v2 breaks<br=
>the short last segment.<br><br>Why 7.0.y needs 335a0378a755<br>- v2 checks=
 SKB_GSO_PARTIAL in gso_type to decide if uh-&gt;len is one<br>  segment. I=
n 7.0.14, skb_segment() only clears gso_size on a tail of one<br>  MSS or l=
ess and leaves gso_type set, so the tail gets the uh-&gt;len of a<br>  full=
 segment. On the wire a 700 byte tail has length 1208, not 708.<br>- Your b=
ase commit has 335a0378a755. The current 7.0.y, 6.18.y and 6.12.y<br>  bran=
ches do not, so with Cc: stable it probably has to be listed as a<br>  prer=
equisite. v1 used skb_is_gso() there and did not have this problem.<br><br>=
Setup<br>- Same as for v1: Intel X520, ixgbe, Proxmox VE 7.0.14-31-pve, UDP=
_SEGMENT<br>  with 1200 byte segments, 150 sends and 825 packets per case, =
half of the<br>  sends with a 700 byte tail. Captured on a second host, eve=
ry UDP length<br>  and checksum on every layer is verified.<br>- Port: only=
 the net/ipv4/udp_offload.c part, same logic, with<br>  uh-&gt;len =3D hton=
s(newlen) because udp_set_len_short() is not in 7.0.14.<br>  The port is at=
tached. mpnic was not tested.<br><br>Results (packets with a wrong UDP leng=
th or checksum / packets on the wire)<br><br>                              =
        7.0.14     +v2     +v2 +335a<br>VXLAN noudpcsum, NIC segments      =
   750/825   75/825     0/825<br>VXLAN noudpcsum, USO off (1)            0/=
825    0/825     0/825<br>VXLAN udpcsum, NIC segments           750/825   7=
5/825     0/825<br>VXLAN udpcsum, USO off (1)              0/825    0/825  =
   0/825<br>VXLAN, single datagrams, no GSO         0/825    0/825     0/82=
5<br>VXLAN, tx checksum offload off          0/825    0/825     0/825<br>VX=
LAN over IPv6, no outer checksum    750/825   75/825     0/825<br>VXLAN ove=
r IPv6, outer checksum       750/825   75/825     0/825<br>VXLAN, inner IPv=
6                     750/825   75/825     0/825<br>netns, veth, bridge, VX=
LAN            750/825   75/825     0/825<br>tap with virtio_net_hdr, bridg=
e,<br>  VXLAN (what a VM sends)             750/825   75/825     0/825<br>V=
XLAN in VXLAN, noudpcsum (2)         750/825   75/825     0/825<br>VXLAN in=
 VXLAN, udpcsum (2)           750/825   75/825     0/825<br>TCP from the ta=
p over VXLAN             0/825    0/825     0/825<br>TCP, inner IPv6, NIC s=
egments           0/825    0/825     0/825<br><br>(1) tx-udp-segmentation o=
ff on the VXLAN device<br>(2) tx-gso-partial and tx-udp_tnl-*segmentation o=
n for the outer VXLAN<br>    device. With the defaults it is segmented in s=
oftware and is correct<br>    on all three kernels.<br><br>- All 75 bad pac=
kets with v2 alone are the 700 byte tails.<br>- v2 + 335a0378a755 was measu=
red in two complete runs, v2 alone in one.<br>  Back on the unfixed kernel =
the 750/825 returned.<br>- In the affected cases the NIC still segments: 22=
5 frames handed to the<br>  driver become 825 packets on the wire.<br><br>O=
ne case I could not confirm: VXLAN in VXLAN over veth between two local<br>=
netns, with the offloads in (2) on. Datagrams received out of 825: 75 on<br=
>7.0.14, 0 with v2 alone, 75 with v2 + 335a0378a755. The receiver drops<br>=
them because __udp_gso_segment() returns -EINVAL from udp_queue_rcv_skb().<=
br>You see all of them arrive on net, so 7.0.y may miss something else ther=
e.<br>I did not look further.<br><br>Not tested: net itself, mpnic, the fra=
g_list and over 64K cases, a real<br>VM, and GRE.<br><br>Tested-by: Phan So=
n &lt;<a href=3D"mailto:sonunix@gmail.com" target=3D"_blank">sonunix@gmail.=
com</a>&gt; # ixgbe X520, port to 7.0.14 with 335a0378a755<br><br>An LLM wa=
s used to help with the port, the measurements and this mail.<br><br>Thanks=
,<br>Son<br></div><div><br><div class=3D"gmail_extra"><div>On Sat, Dec 26, =
2026 10:26 AM, Danish Khateeb &lt;<a href=3D"mailto:danishkhateeb03@gmail.c=
om" target=3D"_blank">danishkhateeb03@gmail.com</a>&gt; wrote:<br><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">UDP GSO packets sent through a tun=
nel such as VXLAN can arrive with a<br>
wrong checksum and get dropped. The reporter sees this with QUIC from a<br>
VM on a host with an ixgbe NIC.<br>
<br>
The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb<br=
>
to cover the whole skb, like for TCP. Since the commits below it only<br>
covers one segment. Intel NICs and fbnic then send a wrong inner<br>
checksum. For NICs that calculate that one themselves, the outer<br>
checksum is wrong.<br>
<br>
Cover the whole skb again, and use skb-&gt;len for the old length, since<br=
>
uh-&gt;len can be the length of one segment. This also fixes nested<br>
tunnels, and packets over 64K.<br>
<br>
Only GSO_PARTIAL needs uh-&gt;len to be one segment, so go back to the full=
<br>
length for other GSO skbs. mpnic relies on the changed checksum, so<br>
adjust it too.<br>
<br>
Fixes: 5f17ae0f595a (&quot;udp: gso: Fix handling checksum in __udp_gso_seg=
ment&quot;)<br>
Fixes: 78effd896eee (&quot;udp: Fix UDP length on last GSO_PARTIAL segment&=
quot;)<br>
Reported-by: Phan Son &lt;<a href=3D"mailto:sonunix@gmail.com" target=3D"_b=
lank">sonunix@gmail.com</a>&gt;<br>
Closes: <a href=3D"https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O=
2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/" rel=3D"noreferrer" target=3D"_b=
lank">https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45=
uVw8cfZcA4eRA@mail.gmail.com/</a><br>
Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank">stable@vger=
.kernel.org</a><br>
Signed-off-by: Danish Khateeb &lt;<a href=3D"mailto:danishkhateeb03@gmail.c=
om" target=3D"_blank">danishkhateeb03@gmail.com</a>&gt;<br>
---<br>
<br>
Notes:<br>
=C2=A0 =C2=A0 v2:<br>
=C2=A0 =C2=A0 - Always use skb-&gt;len for the old length, as suggested by =
Gal. This fixes<br>
=C2=A0 =C2=A0 =C2=A0 nested tunnels.<br>
=C2=A0 =C2=A0 - Only set uh-&gt;len to one segment with GSO_PARTIAL. v1 bro=
ke the checksums<br>
=C2=A0 =C2=A0 =C2=A0 of packets that are split because of their frag_list a=
nd then segmented<br>
=C2=A0 =C2=A0 =C2=A0 again in software. Found by Sashiko.<br>
=C2=A0 =C2=A0 - Use 32 bit lengths for the checksum, for packets over 64K. =
Found by<br>
=C2=A0 =C2=A0 =C2=A0 Sashiko.<br>
<br>
=C2=A0 =C2=A0 v1: <a href=3D"https://lore.kernel.org/netdev/20261224105826.=
501365-1-danishkhateeb03@gmail.com/" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail=
.com/</a><br>
<br>
=C2=A0 =C2=A0 Gal: I didn&#39;t mean nested tunnels in the v1 notes, but VX=
LAN packets that<br>
=C2=A0 =C2=A0 a device passes on after GSO_PARTIAL, and that are then segme=
nted again in<br>
=C2=A0 =C2=A0 software. Their outer checksum is still wrong, with and witho=
ut this<br>
=C2=A0 =C2=A0 patch. I only saw that with a test driver.<br>
<br>
=C2=A0 =C2=A0 Son: Thanks for testing v1. The code has changed, so I didn&#=
39;t add your<br>
=C2=A0 =C2=A0 Tested-by. Could you test this version too?<br>
<br>
=C2=A0 =C2=A0 Tested with KASAN and igb in QEMU, changed to segment like th=
e 82576<br>
=C2=A0 =C2=A0 datasheet describes. UDP GSO with 1200 byte segments, 2490 pa=
ckets each:<br>
=C2=A0 =C2=A0 - VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridge=
d netns over<br>
=C2=A0 =C2=A0 =C2=A0 VXLAN: all arrive, also when the NIC ignores the inner=
 checksum from the<br>
=C2=A0 =C2=A0 =C2=A0 driver.<br>
=C2=A0 =C2=A0 - VXLAN in VXLAN over veth, with tx-gso-partial on: 120 arriv=
e before, all<br>
=C2=A0 =C2=A0 =C2=A0 after.<br>
=C2=A0 =C2=A0 TCP over VXLAN and plain UDP still work, and udpgso.sh passes=
.<br>
<br>
=C2=A0 =C2=A0 The inner checksum that the TSO functions of ixgbe, i40e, ice=
, fbnic and<br>
=C2=A0 =C2=A0 mpnic prepare is correct in all five. I tested the frag_list =
and over 64K<br>
=C2=A0 =C2=A0 cases with skbs built in a test module.<br>
<br>
=C2=A0 =C2=A0 The mpnic part is only needed since its UDP segmentation offl=
oad was<br>
=C2=A0 =C2=A0 added (6617d7ba6ea8), so stable kernels don&#39;t need it.<br=
>
<br>
=C2=A0 =C2=A0 An LLM was used to help with this patch.<br>
<br>
=C2=A0drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |=C2=A0 7 +++---<br>
=C2=A0net/ipv4/udp_offload.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 23 +++++++++++++++-----<br>
=C2=A02 files changed, 21 insertions(+), 9 deletions(-)<br>
<br>
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/eth=
ernet/meta/mpnic/mpnic_txrx.c<br>
index c5b606e39090..b3ec16421b80 100644<br>
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c<br>
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c<br>
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff =
*skb, __le64 *meta,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct skb_shared_info *shinfo;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int l4len, hdrlen;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned char *l4hdr;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__be16 payload_len;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (skb_cow_head(skb, 0))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return true;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 shinfo =3D skb_shinfo(skb);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 l4hdr =3D skb_checksum_start(skb);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0payload_len =3D cpu_to_be16(skb-&gt;len - skb_c=
hecksum_start_offset(skb));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (hdrs-&gt;l4_type =3D=3D MPNIC_TWD_L4_TYPE_T=
CP) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct tcphdr *tcph=
 =3D (struct tcphdr *)l4hdr;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0__be16 payload_len;=
<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 l4len =3D __tcp_hdr=
len(tcph);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0payload_len =3D cpu=
_to_be16(skb-&gt;len -<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sk=
b_checksum_start_offset(skb));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 csum_replace_by_dif=
f(&amp;tcph-&gt;check, (__force __wsum)payload_len);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct udphdr *udph=
 =3D (struct udphdr *)l4hdr;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 l4len =3D sizeof(*u=
dph);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum_replace_by_dif=
f(&amp;udph-&gt;check, (__force __wsum)udph-&gt;len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum_replace_by_dif=
f(&amp;udph-&gt;check, (__force __wsum)payload_len);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 *meta |=3D cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_=
HLEN, l4len / 4) |<br>
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c<br>
index 8c77f6f95fb1..efd69bf2836a 100644<br>
--- a/net/ipv4/udp_offload.c<br>
+++ b/net/ipv4/udp_offload.c<br>
@@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_s=
kb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int sum_truesize =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct sk_buff *segs, *seg;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 struct udphdr *uh;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int mss;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int mss, len;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bool copy_dtor;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__wsum partial;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 __sum16 check;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 int ret =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 u16 newlen;<br>
@@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ip_hdr(gso_skb)-&gt;daddr, 0);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* The checksum covers the whole skb, but after=
 GSO_PARTIAL, uh-&gt;len is<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * the length of one segment.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0partial =3D csum_sub(csum_unfold(udp_hdr(gso_sk=
b)-&gt;check),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 (__force __wsum)htonl(gso_skb-&gt;len));<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 skb_pull(gso_skb, sizeof(*uh));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* clear destructor to avoid skb_segment assign=
ing it to tail */<br>
@@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* compute checksum adjustment based on old len=
gth versus new */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 newlen =3D sizeof(*uh) + mss;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, u=
h-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (skb_is_gso(segs))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mss *=3D skb_shinfo=
(segs)-&gt;gso_segs;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0len =3D sizeof(*uh) + mss;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!(skb_shinfo(segs)-&gt;gso_type &amp; SKB_G=
SO_PARTIAL))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D ~csum_fold(csum_add(partial, (__force=
 __wsum)htonl(len)));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (;;) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (copy_dtor) {<br=
>
@@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Unless skb fits perfectly as GSO_PARTIAL, th=
e trailing<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* segment may not be full MSS, account fo=
r that in the checksum<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!skb_is_gso(seg))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D skb_tail=
_pointer(seg) - skb_transport_header(seg) + seg-&gt;data_len;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, u=
h-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0len =3D skb_tail_pointer(seg) - skb_transport_h=
eader(seg) + seg-&gt;data_len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!(skb_shinfo(seg)-&gt;gso_type &amp; SKB_GS=
O_PARTIAL))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D ~csum_fold(csum_add(partial, (__force=
 __wsum)htonl(len)));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 udp_set_len_short(uh, newlen);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 uh-&gt;check =3D check;<br>
<br>
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3<br>
-- <br>
2.98.0<br>
<br>
</blockquote></div></div></div>

--000000000000926d1c0663894cfd--

--000000000000926d1e0663894cff
Content-Type: text/plain; charset="US-ASCII"; name="udp-gso-fix-v2-port-to-7.0.14.patch"
Content-Disposition: attachment; 
	filename="udp-gso-fix-v2-port-to-7.0.14.patch"
Content-Transfer-Encoding: base64
Content-ID: <>
X-Attachment-Id: 

SGFuZCBwb3J0IHRvIDcuMC4xNCBvZiB0aGUgbmV0L2lwdjQvdWRwX29mZmxvYWQuYyBwYXJ0IG9m
CltQQVRDSCBuZXQgdjJdIHVkcDogZ3NvOiBGaXggY2hlY2tzdW1zIG9mIHR1bm5lbGVkIEdTT19Q
QVJUSUFMIHBhY2tldHMKKDwyMDI2MTIyNjAzMjYwMy4zNjk5Ny0xLWRhbmlzaGtoYXRlZWIwM0Bn
bWFpbC5jb20+KS4gU2FtZSBsb2dpYyBhcyBwb3N0ZWQuCjcuMC4xNCBoYXMgbm8gdWRwX3NldF9s
ZW5fc2hvcnQoKSwgc28gdWgtPmxlbiA9IGh0b25zKG5ld2xlbikgaXMgdXNlZC4KLS0tCi0tLSBh
L25ldC9pcHY0L3VkcF9vZmZsb2FkLmMKKysrIGIvbmV0L2lwdjQvdWRwX29mZmxvYWQuYwpAQCAt
NDg2LDExICs0ODYsMTIgQEAgc3RydWN0IHNrX2J1ZmYgKl9fdWRwX2dzb19zZWdtZW50KHN0cnVj
dAogCXVuc2lnbmVkIGludCBzdW1fdHJ1ZXNpemUgPSAwOwogCXN0cnVjdCBza19idWZmICpzZWdz
LCAqc2VnOwogCXN0cnVjdCB1ZHBoZHIgKnVoOwotCXVuc2lnbmVkIGludCBtc3M7CisJdW5zaWdu
ZWQgaW50IG1zcywgbGVuOwogCWJvb2wgY29weV9kdG9yOworCV9fd3N1bSBwYXJ0aWFsOwogCV9f
c3VtMTYgY2hlY2s7Ci0JX19iZTE2IG5ld2xlbjsKIAlpbnQgcmV0ID0gMDsKKwl1MTYgbmV3bGVu
OwogCiAJbXNzID0gc2tiX3NoaW5mbyhnc29fc2tiKS0+Z3NvX3NpemU7CiAJaWYgKGdzb19za2It
PmxlbiA8PSBzaXplb2YoKnVoKSArIG1zcykKQEAgLTU0MCw2ICs1NDEsMTIgQEAgc3RydWN0IHNr
X2J1ZmYgKl9fdWRwX2dzb19zZWdtZW50KHN0cnVjdAogCQkJCQkJICBpcF9oZHIoZ3NvX3NrYikt
PmRhZGRyLCAwKTsKIAl9CiAKKwkvKiBUaGUgY2hlY2tzdW0gY292ZXJzIHRoZSB3aG9sZSBza2Is
IGJ1dCBhZnRlciBHU09fUEFSVElBTCwgdWgtPmxlbiBpcworCSAqIHRoZSBsZW5ndGggb2Ygb25l
IHNlZ21lbnQuCisJICovCisJcGFydGlhbCA9IGNzdW1fc3ViKGNzdW1fdW5mb2xkKHVkcF9oZHIo
Z3NvX3NrYiktPmNoZWNrKSwKKwkJCSAgIChfX2ZvcmNlIF9fd3N1bSlodG9ubChnc29fc2tiLT5s
ZW4pKTsKKwogCXNrYl9wdWxsKGdzb19za2IsIHNpemVvZigqdWgpKTsKIAogCS8qIGNsZWFyIGRl
c3RydWN0b3IgdG8gYXZvaWQgc2tiX3NlZ21lbnQgYXNzaWduaW5nIGl0IHRvIHRhaWwgKi8KQEAg
LTU2Nyw4ICs1NzQsMTMgQEAgc3RydWN0IHNrX2J1ZmYgKl9fdWRwX2dzb19zZWdtZW50KHN0cnVj
dAogCQkJKHNrYl9zaGluZm8oZ3NvX3NrYiktPnR4X2ZsYWdzICYgU0tCVFhfQU5ZX1RTVEFNUCk7
CiAKIAkvKiBjb21wdXRlIGNoZWNrc3VtIGFkanVzdG1lbnQgYmFzZWQgb24gb2xkIGxlbmd0aCB2
ZXJzdXMgbmV3ICovCi0JbmV3bGVuID0gaHRvbnMoc2l6ZW9mKCp1aCkgKyBtc3MpOwotCWNoZWNr
ID0gY3N1bTE2X2FkZChjc3VtMTZfc3ViKHVoLT5jaGVjaywgdWgtPmxlbiksIG5ld2xlbik7CisJ
bmV3bGVuID0gc2l6ZW9mKCp1aCkgKyBtc3M7CisJaWYgKHNrYl9pc19nc28oc2VncykpCisJCW1z
cyAqPSBza2Jfc2hpbmZvKHNlZ3MpLT5nc29fc2VnczsKKwlsZW4gPSBzaXplb2YoKnVoKSArIG1z
czsKKwlpZiAoIShza2Jfc2hpbmZvKHNlZ3MpLT5nc29fdHlwZSAmIFNLQl9HU09fUEFSVElBTCkp
CisJCW5ld2xlbiA9IGxlbjsKKwljaGVjayA9IH5jc3VtX2ZvbGQoY3N1bV9hZGQocGFydGlhbCwg
KF9fZm9yY2UgX193c3VtKWh0b25sKGxlbikpKTsKIAogCWZvciAoOzspIHsKIAkJaWYgKGNvcHlf
ZHRvcikgewpAQCAtNTgwLDcgKzU5Miw3IEBAIHN0cnVjdCBza19idWZmICpfX3VkcF9nc29fc2Vn
bWVudChzdHJ1Y3QKIAkJaWYgKCFzZWctPm5leHQpCiAJCQlicmVhazsKIAotCQl1aC0+bGVuID0g
bmV3bGVuOworCQl1aC0+bGVuID0gaHRvbnMobmV3bGVuKTsKIAkJdWgtPmNoZWNrID0gY2hlY2s7
CiAKIAkJaWYgKHNlZy0+aXBfc3VtbWVkID09IENIRUNLU1VNX1BBUlRJQUwpCkBAIC01OTYsMTIg
KzYwOCwxMiBAQCBzdHJ1Y3Qgc2tfYnVmZiAqX191ZHBfZ3NvX3NlZ21lbnQoc3RydWN0CiAJLyog
VW5sZXNzIHNrYiBmaXRzIHBlcmZlY3RseSBhcyBHU09fUEFSVElBTCwgdGhlIHRyYWlsaW5nCiAJ
ICogc2VnbWVudCBtYXkgbm90IGJlIGZ1bGwgTVNTLCBhY2NvdW50IGZvciB0aGF0IGluIHRoZSBj
aGVja3N1bQogCSAqLwotCWlmICghc2tiX2lzX2dzbyhzZWcpKQotCQluZXdsZW4gPSBodG9ucyhz
a2JfdGFpbF9wb2ludGVyKHNlZykgLQotCQkJICAgICAgIHNrYl90cmFuc3BvcnRfaGVhZGVyKHNl
ZykgKyBzZWctPmRhdGFfbGVuKTsKLQljaGVjayA9IGNzdW0xNl9hZGQoY3N1bTE2X3N1Yih1aC0+
Y2hlY2ssIHVoLT5sZW4pLCBuZXdsZW4pOworCWxlbiA9IHNrYl90YWlsX3BvaW50ZXIoc2VnKSAt
IHNrYl90cmFuc3BvcnRfaGVhZGVyKHNlZykgKyBzZWctPmRhdGFfbGVuOworCWlmICghKHNrYl9z
aGluZm8oc2VnKS0+Z3NvX3R5cGUgJiBTS0JfR1NPX1BBUlRJQUwpKQorCQluZXdsZW4gPSBsZW47
CisJY2hlY2sgPSB+Y3N1bV9mb2xkKGNzdW1fYWRkKHBhcnRpYWwsIChfX2ZvcmNlIF9fd3N1bSlo
dG9ubChsZW4pKSk7CiAKLQl1aC0+bGVuID0gbmV3bGVuOworCXVoLT5sZW4gPSBodG9ucyhuZXds
ZW4pOwogCXVoLT5jaGVjayA9IGNoZWNrOwogCiAJaWYgKHNlZy0+aXBfc3VtbWVkID09IENIRUNL
U1VNX1BBUlRJQUwpCg==
--000000000000926d1e0663894cff--
