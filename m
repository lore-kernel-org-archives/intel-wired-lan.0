Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB84606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 13:45:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nceZM4Hh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vn5EIk5O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 768EA40707;
	Fri, 25 Dec 2026 13:45:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QeYKxA1jK_RZ; Fri, 25 Dec 2026 13:45:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 782AA406CF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206320;
	b=JDxFjXrHHU443svcdMLJfhQuS7caIBmqtK1PibNDwxZw55nQ3LlO5I4zzhZL2fUvIoTh
	 NGvtBetysPvIEoAIHwJaU23hpJnDIqz7/h72Yl6M0tU+x3zOBM2Mx8fyUMPQbFY1qiOQe
	 4KWciwPo5KDcKtbYrqW0PDc5YvkosSue6UOP9FjPgWeNFqN742BkiYDueUXV0RzeaI+Cl
	 RQtV4fT/4O1jWlOf7W42rEZDiUL3OB9WaMg4VX2G/0w35OxK0ilFd6+0dAjWEQZB6GOZW
	 HHComHZzVg1oPYuN9PH8HPfMnM1aFLkAR3kXKfuUV1Z2mLSGj2dx7lZEBW+7pfyYOBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206320;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=OFIzfiDz5NLJdOcDa/rHdfiE15/JRqemAv48aRKCB/Q=;
	b=ra2pp4AYdGQH8Lpne4xzEbnEu+PtlJYDfYpmsaLPPtdo0g1CtUockrb1mt/vQ0azR0vQ
	 FPvn7ghxyXqRfae+hgPun3aN4oKO1ZbzfjgTGp/8HuJJwRDS1OWlmeK4sbwsn7kgO/x2E
	 eHgbvqCBaY8giUu+DLDzR4B3WNzl2fUG9e0MZoyb3voMUt/ulvyavIJ1mlzMNTAT1ZWDt
	 ZUM4CVPCJsk3cy9K/LLY/9pQ/f6EBD1gNFYh+XEMxYz0WP6ZywZQ/YlX6a8PYj/alb+BT
	 rCRA8HuQbsLjrvY7tqnuPGwPjvtC2s1xzFWP6lF0FcQwM3EmbpqekSsqZa1u4pq1bvQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798206320;
	bh=OFIzfiDz5NLJdOcDa/rHdfiE15/JRqemAv48aRKCB/Q=;
	h=From:In-Reply-To:References:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nceZM4HhuB42HQDbHSwfx5dA09EoRMWwQGuesOmaH6otiaosF2jsr8H2gHtxyFwfn
	 NEcef+BGeiArGL6rM7iVm3NvFzab98gDqujyQT0N+3Htsqm8zsKIuoqhsJV9NovDR5
	 kY6LBvZutTY3oCJ7g3/Ilrsx6YB9RCa0l+RST7roOlS9JH96cdZD7/+4TGsIpQEmBu
	 DN97fRujx3IZns8rtdcGLq3aQpt5VGtvX9YC3lKPsGg+Gkb2KYPmOahd1CCMhkQPLa
	 zF/hLI4+hwLx7WHO4jC8EJ5YnfkJ/l2fIL9/hheXloABvu2ARHwD7PPBV+U/ciEACF
	 0m4WWJf/oEGdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 782AA406CF;
	Fri, 25 Dec 2026 13:45:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A85A12F5
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:04:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 99CC7400E2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:04:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B52XhkcFqysO for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 04:04:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B0E59400B7
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2e; helo=mail-vk1-xa2e.google.com;
 envelope-from=sonunix@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=vn5EIk5O
Received: from mail-vk1-xa2e.google.com (mail-vk1-xa2e.google.com
 [IPv6:2607:f8b0:4864:20::a2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B0E59400B7
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:04:40 +0000 (UTC)
Received: by mail-vk1-xa2e.google.com with SMTP id
 71dfb90a1353d-5f1d7e6b5f9so1852403e0c.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 20:04:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798171479; x=1798776279; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0wJhbvIpdu2W0wDp94CdDwmZ0iPFEnpshVcEkYCvM3s=;
 b=vn5EIk5O/iRKZbWY/eEBoBWCMdw8CwtX0g9ZQRpnErgj71wLVf9uv/qYlan6q9ZUYr
 NnYOAgyamObfrxBkuV7x75qATIps+Q1dnmzUZQtkbUlSv5dwoC/AtN2C+Q2jrZIRT6TI
 bZDXZ5Vt96FdsWwpZ7kg/KMrbUcLZk0D1v9JLtek24zFEh3j3AeQkKNNraz50oIJd/Wc
 hWaspjyKnModKA66zh3GbosHUp+JZiX3gP/Irks2shkVqpMCGMTAwM1tv65U/aRtOKNt
 PVXhyOILR8FuEza4vxqKcvhYcLAbe/TbZiD/zfMkjfCzt/nxl5plXSXM28vuLKiWe0S7
 V9bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798171479; x=1798776279;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0wJhbvIpdu2W0wDp94CdDwmZ0iPFEnpshVcEkYCvM3s=;
 b=KO0xTzwtFjcIv7y1PLXOqBne3COUB+90eYZz3iN2QI8ZUBQTjvrE25b6l5uHei/gnu
 ed+IyGrk1M6ffzuHtSXYJC9/tX11/d3+LTE2ElRq+rlmN903OdaISXSczzkhbTNX4kHF
 1IB7sF7/enQl213OHE/gZJtt8ukum4uJ+ly77Iik50cQiWH/oRCZwyYO6df13eOCgSy6
 gS6JScUlShIlQhbcGWGYiBfhm2oJXkrEvzFK4u1oQJo4NliRoXtfZkHmrDCzq+pd43/I
 zuzBHJ0jmDhYK9wk3vGc8MazbpC5NUPmDDEmS5dFHikfcdpwrOL0aqQqcu+ONB4OHLqg
 ptsQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHPBsKeip1iN4K9+AT/DLzRUpkmBgMVd6ZobaAH1eFWhM1smlPYEmmqkXBfL3Y+o6Xp7NtFs/w/FJUa1H4Fn6M=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG4Foa3fFU7Q+AWGngLsRlZ4sAAdUB3mLe3pTaiQkuRLuvXZBQ4
 P0Ejc06vVqS9vIFcHfjbPG7XkcYfCKSXbG2bHkkxcXwMUnI5zVixAo2YenTzKfHuzpjPoaeP9wc
 Xk1GNpV/HyNQzoATzj5s9lT2Z/3ivFZY=
X-Gm-Gg: AZFdTZdoiwbZGfQeC6S9s/hiFkvXBG+COy0xvUnUE5tlVygtdyYr5/MlZU9laK9c/8B
 /zUY4foRWIn3fLO/CscfiR/qIgsAyxK18aLczfeRFyxidvFgcrTJ14SUKblBDy0EJuBEXzacZI5
 sEdnoVPw+H4/mjXXOv5yM3eexX2qsDTRsKsWxeR5oKIgDlRlW/iJ/oTDl8GXU2j6ZYDRrzmLe/H
 QlYDNHKpENDO5SpyRQCh36Yirjwyn5yF1Clk+3PwKVsz4PfFdlXL+ZH4pqu63CB6UaKB4e5nqXN
 fmjaE7Wg9bcSahn6gTZ7aqvfmRDOHxAhfPfXg+omsFL7RgVuhg1UVDa1uMm57LuZg0YhaV9Nw0q
 iEtXjbG/tVSgx16rlP0bt0vDJoZSs+2lay0quZejNfwuWc+z4yqBzuhVkRg==
X-Received: by 2002:a05:6122:4d1c:b0:5f0:3a4c:dc2b with SMTP id
 71dfb90a1353d-5f1f4bd551amr3617723e0c.9.1798171479019; Thu, 24 Dec 2026
 20:04:39 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:04:38 -0500
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 24 Dec 2026 23:04:37 -0500
From: Phan Son <sonunix@gmail.com>
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 23:04:38 -0500
X-Gm-Features: Aa3M54pec-MUL-v2nTM6n7l9dUi5J6wtprqw7lK4dr0DaIJak802OzQmdtSlaeg
Message-ID: <CAMTpurDq6wrsuhy2xuU1aJqT+v93z4Jir54YjBLgncwkvGU77Q@mail.gmail.com>
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: danishkhateeb03@gmail.com
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
 gal@nvidia.com, alice.kernel@fastmail.im, alexanderduyck@fb.com, 
 daniel.zahka@gmail.com, anthony.l.nguyen@intel.com, kernel-team@meta.com, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000040af8906636d6ce8"
X-Mailman-Approved-At: Fri, 25 Dec 2026 13:45:19 +0000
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	HTML_OBFUSCATE_05_10,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000040af8906636d6ce8
Content-Type: multipart/alternative; boundary="00000000000040af8806636d6ce6"

--00000000000040af8806636d6ce6
Content-Type: text/plain; charset="UTF-8"

Hi Danish,

> Not tested on real hardware. Son, could you try it on your ixgbe host?

Thanks for the patch. I tested the fix on real ixgbe hardware, as a port
to 7.0.14, and it resolves the problem here.

Setup
- NIC: Intel X520 10G SFP+, driver ixgbe, firmware 0x80000656 (15.0.28).
  Features on the port: tx-udp-segmentation, tx-udp_tnl-segmentation,
  tx-udp_tnl-csum-segmentation and tx-gso-partial all on.
- Kernel: Proxmox VE 7.0.14-31-pve, which is 7.0.14 stable plus distro
  patches. It contains both commits named in your Fixes tags.
- A VXLAN device over the ixgbe port (the port is in a Linux bridge) and
  a local sender using UDP_SEGMENT with 1200 byte segments. 150 sends per
  case, alternating 5 full segments and 5 full segments plus a 700 byte
  tail, so 825 packets on the wire. IPv4 only.
- Capture with tcpdump on a second host in the same L2 segment, then the
  inner UDP checksum of every captured packet is verified.

What was tested
- Your patch does not apply to 7.0.y, because 5329647dad ("net: Use
  helpers to get/set UDP len tree-wide") is not there: newlen is still
  __be16 and uh->len is assigned directly. I tested a manual port of the
  net/ipv4/udp_offload.c part that keeps your logic unchanged. The port
  is attached.
- With only the udp_offload.c part of 5329647dad applied first, your
  patch applies as posted. I did not build that variant.
- The mpnic part was not tested, the driver is not in this tree.

Results (packets with a wrong inner UDP checksum / packets on the wire)

                                 7.0.14   7.0.14+fix  7.0.14 again
VXLAN noudpcsum, NIC segments    750/825    0/825       750/825
VXLAN noudpcsum, USO off (1)       0/825    0/825         0/825
VXLAN udpcsum, NIC segments      750/825    0/825       750/825
VXLAN udpcsum, USO off (1)         0/825    0/825         0/825
VXLAN, single datagrams, no GSO    0/825    0/825         0/825
VXLAN, tx checksum offload off     0/825    0/825         0/825

(1) tx-udp-segmentation off on the VXLAN device

- The fixed kernel was measured in two complete runs with the same
  result. A few other runs on it captured nothing on the second host.
  I believe that was my capture setup, and they are not counted.
- In the two NIC segmented cases the NIC still does the segmentation with
  the fix: 225 frames handed to the driver become 825 packets on the wire.
- The outer UDP checksum was correct in all udpcsum cases, with and
  without the fix. Inner IP checksums were always correct.
- Booting back into the unfixed kernel brought the problem back.

Correction to my original report: I wrote that the second and later
segments are wrong. That was not accurate. On the unfixed kernel every
segment cut by the NIC, including the first one, carries a checksum that
is too large by exactly (segments - 1) x MSS, here 4 x 1200 = 4800 for a
5 segment skb. Only the short tail, which is sent as its own packet, is
correct. This matches your explanation that the checksum covers one
segment while the driver expects it to cover the whole skb.

For the udp_offload.c part, if the attached port looks right to you:

Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14

An LLM was used to help with the port, the measurements and this mail.

I can test a 7.0.y backport or a v2 on the same host if that helps.

Thanks,
Son


On Thu, Dec 24, 2026 05:58 PM, Danish Khateeb <danishkhateeb03@gmail.com>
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
> Cover the whole skb again, and keep only uh->len at one segment. mpnic
> relies on the changed checksum, so adjust it too.
>
> Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in
> __udp_gso_segment")
> Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
> Reported-by: Phan Son <sonunix@gmail.com>
> Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL
> 6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
> Cc: stable@vger.kernel.org
> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> ---
>
> Notes:
>     b10b446ce7ad, which the report names, still works. It breaks with
>     5f17ae0f595a.
>
>     Tested with KASAN and igb in QEMU, changed to segment like the 82576
>     datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each
>     over VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns
>     over VXLAN:
>     - Before: only the 120 packets that are not segmented by the NIC
> arrive.
>       Same when the NIC ignores the inner checksum from the driver, because
>       then the outer one is wrong.
>     - After: all arrive in both cases. TCP over VXLAN and plain UDP work
>       before and after.
>
>     I also ran the TSO functions of ixgbe, i40e, ice, fbnic and mpnic on
> such
>     skbs, and the inner checksum they prepare is now correct in all five.
>     udpgso.sh passes.
>
>     Not tested on real hardware. Son, could you try it on your ixgbe host?
>
>     VXLAN packets that are segmented a second time in software, after
>     GSO_PARTIAL, have a wrong outer checksum with and without this patch.
>
>     The mpnic part is only needed since its UDP segmentation offload was
>     added (6617d7ba6ea8), so stable kernels don't need it.
>
>     An LLM was used to help with this patch.
>
>  drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++----
>  net/ipv4/udp_offload.c                       | 20 +++++++++++++++++---
>  2 files changed, 20 insertions(+), 7 deletions(-)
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
> +       payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb)
> );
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
> index 8c77f6f95fb1..5823a8f768f8 100644
> --- a/net/ipv4/udp_offload.c
> +++ b/net/ipv4/udp_offload.c
> @@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>         unsigned int mss;
>         bool copy_dtor;
>         __sum16 check;
> +       __be16 oldlen;
>         int ret = 0;
>         u16 newlen;
> +       u16 len;
>
>         mss = skb_shinfo(gso_skb)->gso_size;
>         if (gso_skb->len <= sizeof(*uh) + mss)
> @@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>                                                   ip_hdr(gso_skb)->daddr,
> 0);
>         }
>
> +       /* With GSO_PARTIAL, uh->len is the length of one segment, but the
> +        * checksum covers the whole skb.
> +        */
> +       if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
> +               oldlen = htons(gso_skb->len);
> +       else
> +               oldlen = udp_hdr(gso_skb)->len;
> +
>         skb_pull(gso_skb, sizeof(*uh));
>
>         /* clear destructor to avoid skb_segment assigning it to tail */
> @@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>
>         /* compute checksum adjustment based on old length versus new */
>         newlen = sizeof(*uh) + mss;
> -       check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +       if (skb_is_gso(segs))
> +               mss *= skb_shinfo(segs)->gso_segs;
> +       check = csum16_add(csum16_sub(uh->check, oldlen),
> +                          htons(sizeof(*uh) + mss));
>
>         for (;;) {
>                 if (copy_dtor) {
> @@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff
> *gso_skb,
>         /* Unless skb fits perfectly as GSO_PARTIAL, the trailing
>          * segment may not be full MSS, account for that in the checksum
>          */
> +       len = skb_tail_pointer(seg) - skb_transport_header(seg) +
> seg->data_len;
>         if (!skb_is_gso(seg))
> -               newlen = skb_tail_pointer(seg) - skb_transport_header(seg)
> + seg->data_len;
> -       check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
> +               newlen = len;
> +       check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));
>
>         udp_set_len_short(uh, newlen);
>         uh->check = check;
>
> base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
> --
> 2.98.0
>
>

--00000000000040af8806636d6ce6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<pre>Hi Danish,

&gt; Not tested on real hardware. Son, could you try it on your ixgbe host?

Thanks for the patch. I tested the fix on real ixgbe hardware, as a port
to 7.0.14, and it resolves the problem here.

Setup
- NIC: Intel X520 10G SFP+, driver ixgbe, firmware 0x80000656 (15.0.28).
  Features on the port: tx-udp-segmentation, tx-udp_tnl-segmentation,
  tx-udp_tnl-csum-segmentation and tx-gso-partial all on.
- Kernel: Proxmox VE 7.0.14-31-pve, which is 7.0.14 stable plus distro
  patches. It contains both commits named in your Fixes tags.
- A VXLAN device over the ixgbe port (the port is in a Linux bridge) and
  a local sender using UDP_SEGMENT with 1200 byte segments. 150 sends per
  case, alternating 5 full segments and 5 full segments plus a 700 byte
  tail, so 825 packets on the wire. IPv4 only.
- Capture with tcpdump on a second host in the same L2 segment, then the
  inner UDP checksum of every captured packet is verified.

What was tested
- Your patch does not apply to 7.0.y, because 5329647dad (&quot;net: Use
  helpers to get/set UDP len tree-wide&quot;) is not there: newlen is still
  __be16 and uh-&gt;len is assigned directly. I tested a manual port of the
  net/ipv4/udp_offload.c part that keeps your logic unchanged. The port
  is attached.
- With only the udp_offload.c part of 5329647dad applied first, your
  patch applies as posted. I did not build that variant.
- The mpnic part was not tested, the driver is not in this tree.

Results (packets with a wrong inner UDP checksum / packets on the wire)

                                 7.0.14   7.0.14+fix  7.0.14 again
VXLAN noudpcsum, NIC segments    750/825    0/825       750/825
VXLAN noudpcsum, USO off (1)       0/825    0/825         0/825
VXLAN udpcsum, NIC segments      750/825    0/825       750/825
VXLAN udpcsum, USO off (1)         0/825    0/825         0/825
VXLAN, single datagrams, no GSO    0/825    0/825         0/825
VXLAN, tx checksum offload off     0/825    0/825         0/825

(1) tx-udp-segmentation off on the VXLAN device

- The fixed kernel was measured in two complete runs with the same
  result. A few other runs on it captured nothing on the second host.
  I believe that was my capture setup, and they are not counted.
- In the two NIC segmented cases the NIC still does the segmentation with
  the fix: 225 frames handed to the driver become 825 packets on the wire.
- The outer UDP checksum was correct in all udpcsum cases, with and
  without the fix. Inner IP checksums were always correct.
- Booting back into the unfixed kernel brought the problem back.

Correction to my original report: I wrote that the second and later
segments are wrong. That was not accurate. On the unfixed kernel every
segment cut by the NIC, including the first one, carries a checksum that
is too large by exactly (segments - 1) x MSS, here 4 x 1200 =3D 4800 for a
5 segment skb. Only the short tail, which is sent as its own packet, is
correct. This matches your explanation that the checksum covers one
segment while the driver expects it to cover the whole skb.

For the udp_offload.c part, if the attached port looks right to you:

Tested-by: Phan Son &lt;<a href=3D"mailto:sonunix@gmail.com">sonunix@gmail.=
com</a>&gt; # ixgbe X520, port to 7.0.14

An LLM was used to help with the port, the measurements and this mail.

I can test a 7.0.y backport or a v2 on the same host if that helps.

Thanks,
Son</pre><br><div class=3D"gmail_extra"><div>On Thu, Dec 24, 2026 05:58 PM,=
 Danish Khateeb &lt;<a href=3D"mailto:danishkhateeb03@gmail.com">danishkhat=
eeb03@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">UDP GSO =
packets sent through a tunnel such as VXLAN can arrive with a<br>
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
Cover the whole skb again, and keep only uh-&gt;len at one segment. mpnic<b=
r>
relies on the changed checksum, so adjust it too.<br>
<br>
Fixes: 5f17ae0f595a (&quot;udp: gso: Fix handling checksum in __udp_gso_seg=
ment&quot;)<br>
Fixes: 78effd896eee (&quot;udp: Fix UDP length on last GSO_PARTIAL segment&=
quot;)<br>
Reported-by: Phan Son &lt;<a href=3D"mailto:sonunix@gmail.com" target=3D"_b=
lank">sonunix@gmail.com</a>&gt;<br>
Closes: <a href=3D"https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O=
2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/" rel=3D"noreferrer" target=3D"_b=
lank">https://lore.kernel.org/netdev<wbr>/CAMTpurBvr-ebHNMB-KF_JD9O2sWL<wbr=
>6ydvoqB45uVw8cfZcA4eRA@mail.<wbr>gmail.com/</a><br>
Cc: <a href=3D"mailto:stable@vger.kernel.org" target=3D"_blank">stable@vger=
.kernel.org</a><br>
Signed-off-by: Danish Khateeb &lt;<a href=3D"mailto:danishkhateeb03@gmail.c=
om" target=3D"_blank">danishkhateeb03@gmail.com</a>&gt;<br>
---<br>
<br>
Notes:<br>
=C2=A0 =C2=A0 b10b446ce7ad, which the report names, still works. It breaks =
with<br>
=C2=A0 =C2=A0 5f17ae0f595a.<br>
<br>
=C2=A0 =C2=A0 Tested with KASAN and igb in QEMU, changed to segment like th=
e 82576<br>
=C2=A0 =C2=A0 datasheet describes. UDP GSO with 1200 byte segments, 2490 pa=
ckets each<br>
=C2=A0 =C2=A0 over VXLAN (IPv4 and IPv6), GRE with checksum, and from a bri=
dged netns<br>
=C2=A0 =C2=A0 over VXLAN:<br>
=C2=A0 =C2=A0 - Before: only the 120 packets that are not segmented by the =
NIC arrive.<br>
=C2=A0 =C2=A0 =C2=A0 Same when the NIC ignores the inner checksum from the =
driver, because<br>
=C2=A0 =C2=A0 =C2=A0 then the outer one is wrong.<br>
=C2=A0 =C2=A0 - After: all arrive in both cases. TCP over VXLAN and plain U=
DP work<br>
=C2=A0 =C2=A0 =C2=A0 before and after.<br>
<br>
=C2=A0 =C2=A0 I also ran the TSO functions of ixgbe, i40e, ice, fbnic and m=
pnic on such<br>
=C2=A0 =C2=A0 skbs, and the inner checksum they prepare is now correct in a=
ll five.<br>
=C2=A0 =C2=A0 udpgso.sh passes.<br>
<br>
=C2=A0 =C2=A0 Not tested on real hardware. Son, could you try it on your ix=
gbe host?<br>
<br>
=C2=A0 =C2=A0 VXLAN packets that are segmented a second time in software, a=
fter<br>
=C2=A0 =C2=A0 GSO_PARTIAL, have a wrong outer checksum with and without thi=
s patch.<br>
<br>
=C2=A0 =C2=A0 The mpnic part is only needed since its UDP segmentation offl=
oad was<br>
=C2=A0 =C2=A0 added (6617d7ba6ea8), so stable kernels don&#39;t need it.<br=
>
<br>
=C2=A0 =C2=A0 An LLM was used to help with this patch.<br>
<br>
=C2=A0drivers/net/ethernet/meta/mpn<wbr>ic/mpnic_txrx.c |=C2=A0 7 +++----<b=
r>
=C2=A0net/ipv4/udp_offload.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 20 +++++++++++++++++---<br>
=C2=A02 files changed, 20 insertions(+), 7 deletions(-)<br>
<br>
diff --git a/drivers/net/ethernet/meta/mp<wbr>nic/mpnic_txrx.c b/drivers/ne=
t/ethernet/meta/mp<wbr>nic/mpnic_txrx.c<br>
index c5b606e39090..b3ec16421b80 100644<br>
--- a/drivers/net/ethernet/meta/mp<wbr>nic/mpnic_txrx.c<br>
+++ b/drivers/net/ethernet/meta/mp<wbr>nic/mpnic_txrx.c<br>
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
hecksum_start_offset(skb)<wbr>);<br>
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
b_checksum_start_offset(<wbr>skb));<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 csum_replace_by_dif=
f(&amp;tcph-&gt;ch<wbr>eck, (__force __wsum)payload_len);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 } else {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct udphdr *udph=
 =3D (struct udphdr *)l4hdr;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 l4len =3D sizeof(*u=
dph);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum_replace_by_dif=
f(&amp;udph-&gt;c<wbr>heck, (__force __wsum)udph-&gt;len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum_replace_by_dif=
f(&amp;udph-&gt;c<wbr>heck, (__force __wsum)payload_len);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 *meta |=3D cpu_to_le64(FIELD_PREP(MPNIC_T<wbr>W=
D_L4_HLEN, l4len / 4) |<br>
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c<br>
index 8c77f6f95fb1..5823a8f768f8 100644<br>
--- a/net/ipv4/udp_offload.c<br>
+++ b/net/ipv4/udp_offload.c<br>
@@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned int mss;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 bool copy_dtor;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 __sum16 check;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0__be16 oldlen;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 int ret =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 u16 newlen;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0u16 len;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 mss =3D skb_shinfo(gso_skb)-&gt;gso_size;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (gso_skb-&gt;len &lt;=3D sizeof(*uh) + mss)<=
br>
@@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ip_hdr(gso_skb)-&gt;daddr, 0);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0/* With GSO_PARTIAL, uh-&gt;len is the length o=
f one segment, but the<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 * checksum covers the whole skb.<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 */<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (skb_shinfo(gso_skb)-&gt;gso_type &amp; SKB_=
GSO_PARTIAL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oldlen =3D htons(gs=
o_skb-&gt;len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0oldlen =3D udp_hdr(=
gso_skb)-&gt;len;<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 skb_pull(gso_skb, sizeof(*uh));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* clear destructor to avoid skb_segment assign=
ing it to tail */<br>
@@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* compute checksum adjustment based on old len=
gth versus new */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 newlen =3D sizeof(*uh) + mss;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;chec<wbr=
>k, uh-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (skb_is_gso(segs))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mss *=3D skb_shinfo=
(segs)-&gt;gso_segs;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;chec<wbr=
>k, oldlen),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 htons(sizeof(*uh) + mss));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 for (;;) {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (copy_dtor) {<br=
>
@@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_=
skb,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Unless skb fits perfectly as GSO_PARTIAL, th=
e trailing<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0* segment may not be full MSS, account fo=
r that in the checksum<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0len =3D skb_tail_pointer(seg) - skb_transport_h=
eader(seg) + seg-&gt;data_len;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!skb_is_gso(seg))<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D skb_tail=
_pointer(seg) - skb_transport_header(seg) + seg-&gt;data_len;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;chec<wbr=
>k, uh-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;chec<wbr=
>k, oldlen), htons(len));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 udp_set_len_short(uh, newlen);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 uh-&gt;check =3D check;<br>
<br>
base-commit: 19ccdec18fd37b0d8444f1eccf231f<wbr>2e344450a2<br>
-- <br>
2.98.0<br>
<br>
</blockquote></div></div>

--00000000000040af8806636d6ce6--

--00000000000040af8906636d6ce8
Content-Type: text/x-patch; charset="UTF-8"; name="udp-gso-fix-port-to-7.0.14.patch"
Content-Disposition: attachment; filename="udp-gso-fix-port-to-7.0.14.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: ca0ebd26ae5794b5_0.1

SGFuZCBwb3J0IG9mIHRoZSB1ZHBfb2ZmbG9hZC5jIGZpeCB0byB0aGUgNy4wLjE0IGNvZGUKKDcu
MC4xNCBoYXMgbm8gdWRwX3NldF9sZW5fc2hvcnQoKSwgbmV3bGVuIGlzIF9fYmUxNiB0aGVyZSku
Ci0tLQotLS0gYS9uZXQvaXB2NC91ZHBfb2ZmbG9hZC5jCisrKyBiL25ldC9pcHY0L3VkcF9vZmZs
b2FkLmMKQEAgLTQ5MCw3ICs0OTAsOSBAQCBzdHJ1Y3Qgc2tfYnVmZiAqX191ZHBfZ3NvX3NlZ21l
bnQoc3RydWN0IHNrX2J1ZmYgKmdzb19za2IsCiAJYm9vbCBjb3B5X2R0b3I7CiAJX19zdW0xNiBj
aGVjazsKIAlfX2JlMTYgbmV3bGVuOworCV9fYmUxNiBvbGRsZW47CiAJaW50IHJldCA9IDA7CisJ
dTE2IGxlbjsKIAogCW1zcyA9IHNrYl9zaGluZm8oZ3NvX3NrYiktPmdzb19zaXplOwogCWlmIChn
c29fc2tiLT5sZW4gPD0gc2l6ZW9mKCp1aCkgKyBtc3MpCkBAIC01NDAsNiArNTQyLDE0IEBAIHN0
cnVjdCBza19idWZmICpfX3VkcF9nc29fc2VnbWVudChzdHJ1Y3Qgc2tfYnVmZiAqZ3NvX3NrYiwK
IAkJCQkJCSAgaXBfaGRyKGdzb19za2IpLT5kYWRkciwgMCk7CiAJfQogCisJLyogV2l0aCBHU09f
UEFSVElBTCwgdWgtPmxlbiBpcyB0aGUgbGVuZ3RoIG9mIG9uZSBzZWdtZW50LCBidXQgdGhlCisJ
ICogY2hlY2tzdW0gY292ZXJzIHRoZSB3aG9sZSBza2IuCisJICovCisJaWYgKHNrYl9zaGluZm8o
Z3NvX3NrYiktPmdzb190eXBlICYgU0tCX0dTT19QQVJUSUFMKQorCQlvbGRsZW4gPSBodG9ucyhn
c29fc2tiLT5sZW4pOworCWVsc2UKKwkJb2xkbGVuID0gdWRwX2hkcihnc29fc2tiKS0+bGVuOwor
CiAJc2tiX3B1bGwoZ3NvX3NrYiwgc2l6ZW9mKCp1aCkpOwogCiAJLyogY2xlYXIgZGVzdHJ1Y3Rv
ciB0byBhdm9pZCBza2Jfc2VnbWVudCBhc3NpZ25pbmcgaXQgdG8gdGFpbCAqLwpAQCAtNTY4LDcg
KzU3OCwxMCBAQCBzdHJ1Y3Qgc2tfYnVmZiAqX191ZHBfZ3NvX3NlZ21lbnQoc3RydWN0IHNrX2J1
ZmYgKmdzb19za2IsCiAKIAkvKiBjb21wdXRlIGNoZWNrc3VtIGFkanVzdG1lbnQgYmFzZWQgb24g
b2xkIGxlbmd0aCB2ZXJzdXMgbmV3ICovCiAJbmV3bGVuID0gaHRvbnMoc2l6ZW9mKCp1aCkgKyBt
c3MpOwotCWNoZWNrID0gY3N1bTE2X2FkZChjc3VtMTZfc3ViKHVoLT5jaGVjaywgdWgtPmxlbiks
IG5ld2xlbik7CisJaWYgKHNrYl9pc19nc28oc2VncykpCisJCW1zcyAqPSBza2Jfc2hpbmZvKHNl
Z3MpLT5nc29fc2VnczsKKwljaGVjayA9IGNzdW0xNl9hZGQoY3N1bTE2X3N1Yih1aC0+Y2hlY2ss
IG9sZGxlbiksCisJCQkgICBodG9ucyhzaXplb2YoKnVoKSArIG1zcykpOwogCiAJZm9yICg7Oykg
ewogCQlpZiAoY29weV9kdG9yKSB7CkBAIC01OTYsMTAgKzYwOSwxMCBAQCBzdHJ1Y3Qgc2tfYnVm
ZiAqX191ZHBfZ3NvX3NlZ21lbnQoc3RydWN0IHNrX2J1ZmYgKmdzb19za2IsCiAJLyogVW5sZXNz
IHNrYiBmaXRzIHBlcmZlY3RseSBhcyBHU09fUEFSVElBTCwgdGhlIHRyYWlsaW5nCiAJICogc2Vn
bWVudCBtYXkgbm90IGJlIGZ1bGwgTVNTLCBhY2NvdW50IGZvciB0aGF0IGluIHRoZSBjaGVja3N1
bQogCSAqLworCWxlbiA9IHNrYl90YWlsX3BvaW50ZXIoc2VnKSAtIHNrYl90cmFuc3BvcnRfaGVh
ZGVyKHNlZykgKyBzZWctPmRhdGFfbGVuOwogCWlmICghc2tiX2lzX2dzbyhzZWcpKQotCQluZXds
ZW4gPSBodG9ucyhza2JfdGFpbF9wb2ludGVyKHNlZykgLQotCQkJICAgICAgIHNrYl90cmFuc3Bv
cnRfaGVhZGVyKHNlZykgKyBzZWctPmRhdGFfbGVuKTsKLQljaGVjayA9IGNzdW0xNl9hZGQoY3N1
bTE2X3N1Yih1aC0+Y2hlY2ssIHVoLT5sZW4pLCBuZXdsZW4pOworCQluZXdsZW4gPSBodG9ucyhs
ZW4pOworCWNoZWNrID0gY3N1bTE2X2FkZChjc3VtMTZfc3ViKHVoLT5jaGVjaywgb2xkbGVuKSwg
aHRvbnMobGVuKSk7CiAKIAl1aC0+bGVuID0gbmV3bGVuOwogCXVoLT5jaGVjayA9IGNoZWNrOwo=
--00000000000040af8906636d6ce8--
