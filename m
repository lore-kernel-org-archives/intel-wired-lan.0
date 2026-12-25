Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA5A9606A320
	for <intel-wired-lan@archiver.kernel.org>; Fri, 25 Dec 2026 13:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=JEoeR7bT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVV7bUWV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AE59D6064E;
	Fri, 25 Dec 2026 13:45:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jc4g82SD8Tl9; Fri, 25 Dec 2026 13:45:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3D2546063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206321;
	b=WQ/lzOkjNoP1Ht6bvHBmfjUaxIkrblcxULdfUlvd+69MtqgvgFJbKLlizynAEW3BxjY/
	 ewRHQimcHJgorgg9AJbqRoi6jKU+vjm7mW4DyUsUF1F0WsoNgq99cP98MgoaGJLTOeRol
	 AH3LT/0a1ORRetjTURGr56dWVzoTivhmwF6naWZ60n0SUIoIinTLswsYTAuGzrERnTx7B
	 v6HGTCYQd7nBDFHVW49J9XawpvT3DNjG85PJhB6smv3aOahOScPESmPj51WYvnanLCN0m
	 5tXd9twh5TDL+EZI6QDOCog0B98Pi2rVm1v6gAY9cj2nySwHl7wEptA3wDwc/DTChew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206321;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=STerbyVlpYEE3ZyAjA3xM2bqZzbRjOeQgY0NJZZsKTc=;
	b=o42V7XE/wTJPM/0trpCXg2lmrxU0EKwMmdUvs29AyK+lUpGaNO3O/30/03IEzE3aoYUU
	 +J9l5F3ZC0PP5m+egJZnSfAmg+An9ot7gQm2vg5u5qv9AOsI0Uz3+7WUovak+DSNxujhb
	 nq+NKpqWUqyIBShA1MzreRFy8xh66OaSeIrUpDBE6ZO6sRsdYBIBG52raW+XEhfGlvrii
	 +CQYLQcblAt6yeaKnQ29iv9SoEv+7f1mH1szlrNXcF4+ceYHqNaVV5JvpBcOzlSvmxI9n
	 qU/lS7FFb8v+MTl4ZegFXK9kZrOsZ86vzOSj2b29Gl6ZGjSbqVY28qew3gbGw5avK9Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798206321;
	bh=STerbyVlpYEE3ZyAjA3xM2bqZzbRjOeQgY0NJZZsKTc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JEoeR7bTqSD9iuBBMSqFvfN8CDriAuSmMeLDrHSZkhPZNorItnB2FgLlHNzA5oONT
	 FLKt9BcZbSgPQ4h0BjH5k630Mqzv2xKWPuRAnt6ijPkBpVyNfGe1RtszqeCWiIMMwG
	 TjdeOFYVg3csuRWRhjsMQFcf6iE6pZ8zC9q8fn7LY3Qq8o2XnJLHWqGl2AOCEufD77
	 JOx8iYCGNLVX9eZtNarSF08rKz5mqwB61m3tzV/hMLgDIF44/EWHruJFxcMRXXGLOh
	 vQOHU4/Hx+sUUi6T3CYSVYmmftEqopFg0IWqkTbVq3DE8CqrxoeH26FgR7DIAhJxX+
	 u1mb94axFKLgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D2546063A;
	Fri, 25 Dec 2026 13:45:21 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 358AB3A4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:15:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 25B3940A80
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:15:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ETTVXuyI27QQ for <intel-wired-lan@lists.osuosl.org>;
 Fri, 25 Dec 2026 04:15:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5C7C040A7A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e34; helo=mail-vs1-xe34.google.com;
 envelope-from=sonunix@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=gVV7bUWV
Received: from mail-vs1-xe34.google.com (mail-vs1-xe34.google.com
 [IPv6:2607:f8b0:4864:20::e34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C7C040A7A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 04:15:28 +0000 (UTC)
Received: by mail-vs1-xe34.google.com with SMTP id
 ada2fe7eead31-7ddc89edaebso812125137.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 20:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798172127; x=1798776927; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=STerbyVlpYEE3ZyAjA3xM2bqZzbRjOeQgY0NJZZsKTc=;
 b=gVV7bUWVOJH9mLQPJgcR8cpodSr3anlONxoofnUO0w/jkwTR0saTnUJXLOV2uewcQl
 05TK7HbRwTPIlAe4JEc2ZaCFyIjX7QsEBVjemcwJGZb1PIke+05ZZlFntk8USSDOvtR7
 sLUKvhMiGY9StTPX3vZuvqdCP25j8j/tQxMIaUitbOS1WWjdQUXZ6bP4jx2fYG8GCnf6
 /ZdGXwUFZQexUeo8qdBgERSdMEqzy6+4jYjVdo8fA+WDJO3U25TiGxDw9v3skThO0JE1
 u7b6MvxrjNf9If9FJAMJfvrEhTs8Uf/9u46SIfrXr0xZqJwYQBjl6Q1dbYfGXnb2uliz
 VCsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798172127; x=1798776927;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=STerbyVlpYEE3ZyAjA3xM2bqZzbRjOeQgY0NJZZsKTc=;
 b=AMJIStNrQxCuPWq32X4OBWEeKzAWUwNs0CDFCG6vb1DEvu7cqYAu53alp8gXN0j0Ew
 UzSe/8BKKntjbOWZvKMKwKI55QeolaD/sO1aZzDrmDT9PzJqshwL/Wq/VYn+IS2qwsj/
 UpK4IB5wbyY4bL0PG6IwIcLjiFLP+IsOm2hlxHUWcipGgIwWG8B2oZHCq7uicC8wuF7p
 KW7rZ72G4AN2CglfsAHE21bE1Zg29lNoULuuCCwk9lelajY9KaQZY72PdTHMtmAqB1uG
 E2vqKvGUn7Rx/ChrB40bxvAcqPze7JsTMHO+PK9+iJng650UIE27c/YiGLqA+Mv0dW4+
 t5hw==
X-Forwarded-Encrypted: i=1;
 AL+hErFl2M6kOuB04C/BH7fl333Be49GNE7MvGx+eXu7oZhai9XMRoRmUG7Aef0xaWxYeZKO7B8+5PaoxUupfRthycw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uESrlIr4zB4myCIWPUzRnAr/1d+AcjDw62eUA5eETckQ5k0OvC6
 z8JW21BIy56YhLYiom0DzVrJ1sfA8jRmo7s85o8kWPjqmvfPtun2ziXzeYBN+dtNwyGatrPFz//
 MZEItCeIEsnhh7w3S/jkeZEUkp5tPm1c=
X-Gm-Gg: AZFdTZfwQujv+YW0X9bPo33Cvey7fBAa47YPx7Ser4KXDOFoCdFUBVvH0uByaJ22fD/
 h192yWSI04SjpSC3T2izn5IVZzr+EkXN56wxsqqZEfajGWgjBwMlpW3eK5WjMrgeWrkTpIDSteC
 fqRhFawRyupsqmtUdm82j9aHjN/280Xe371f0sXsrCdgzmCCGsLT38jq8okJZYcVCtQ64ghTcs/
 hkq6i3769WpPqt9hgASdbMI6QBIxfV7hHDVMg0S5LOXyVvpVjAFN0NopY6zva6S9YhWaeSpbJB+
 zMR/ko6KbMyGKuBOXMwbhABpaQDkDuxEMLUA0nxW63Rzy713zUrn1vhxjK72IRTiLtDAKYB8n1n
 OVTwFfXYcqG/+J0hfAB4VBWtoynBEn7hor99rQib4GqmUVBY5/8vkKaww+A==
X-Received: by 2002:a05:6102:3711:b0:7db:320c:8f1a with SMTP id
 ada2fe7eead31-7ddc0063e4emr3496598137.34.1798172126830; Thu, 24 Dec 2026
 20:15:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224105826.501365-1-danishkhateeb03@gmail.com>
In-Reply-To: <20261224105826.501365-1-danishkhateeb03@gmail.com>
From: Phan Son <sonunix@gmail.com>
Date: Fri, 25 Dec 2026 11:15:15 +0700
X-Gm-Features: Aa3M54rNBm-lTLdtVf28auk1rb8SB1O7qFkPbqxQdRlEXRo-uyBDiDNsvpeUPFg
Message-ID: <CAMTpurDA4W=qNYvdfvYHbm+ETbeeA=i0t+TO8oHG17WSbVSfMQ@mail.gmail.com>
Subject: Re: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL
 packets
To: danishkhateeb03@gmail.com
Cc: willemb@google.com, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
 gal@nvidia.com, alice.kernel@fastmail.im, alexanderduyck@fb.com, 
 daniel.zahka@gmail.com, anthony.l.nguyen@intel.com, kernel-team@meta.com, 
 netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, 
 regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000dd670406636d92a0"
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000dd670406636d92a0
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text, the lists rejected the HTML part of my first
mail. Sorry for the duplicate.]

Hi Danish,


> Not tested on real hardware. Son, could you try it on your ixgbe host?

Thanks for the patch. I tested the fix on real ixgbe hardware, as a port
to 7.0.14, and it resolves the problem here.

Setup:
- NIC: Intel X520 10G SFP+, driver ixgbe, firmware 0x80000656 (15.0.28).
tx-udp-segmentation, tx-udp_tnl-segmentation,
tx-udp_tnl-csum-segmentation and tx-gso-partial are all on.

- Kernel: Proxmox VE 7.0.14-31-pve, which is 7.0.14 stable plus distro
patches. It contains both commits named in your Fixes tags.
- A VXLAN device over the ixgbe port (the port is in a Linux bridge) and
a local sender using UDP_SEGMENT with 1200 byte segments. 150 sends per
case, alternating 5 full segments and 5 full segments plus a 700 byte
tail, so 825 packets on the wire. IPv4 only.
- Capture with tcpdump on a second host in the same L2 segment, then the
inner UDP checksum of every captured packet is verified.

What was tested:
- Your patch does not apply to 7.0.y, because 5329647dad ("net: Use
helpers to get/set UDP len tree-wide") is not there: newlen is still
__be16 and uh->len is assigned directly. I tested a manual port of the
net/ipv4/udp_offload.c part that keeps your logic unchanged. The port
is attached.
- With only the udp_offload.c part of 5329647dad applied first, your
patch applies as posted. I did not build that variant.
- The mpnic part was not tested, the driver is not in this tree.

Results, as packets with a wrong inner UDP checksum out of 825 on the
wire, in the order: 7.0.14, 7.0.14 with the fix, 7.0.14 again.
- VXLAN noudpcsum, segmented by the NIC: 750, 0, 750
- VXLAN udpcsum, segmented by the NIC: 750, 0, 750
- VXLAN noudpcsum, tx-udp-segmentation off on the VXLAN device: 0, 0, 0
- VXLAN udpcsum, tx-udp-segmentation off on the VXLAN device: 0, 0, 0
- VXLAN, single datagrams, no GSO: 0, 0, 0
- VXLAN, tx checksum offload off: 0, 0, 0

Notes:

- The fixed kernel was measured in two complete runs with the same
result. A few other runs on it captured nothing on the second host.
I believe that was my capture setup, and they are not counted.
- In the two NIC segmented cases the NIC still does the segmentation with
the fix: 225 frames handed to the driver become 825 packets on the wire.
- The outer UDP checksum was correct in all udpcsum cases, with and
without the fix. Inner IP checksums were always correct.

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
> Closes:
> https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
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

--000000000000dd670406636d92a0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"auto">[Resending as plain text, the lists rejected th=
e HTML part of my first<br>mail. Sorry for the duplicate.]<br><br>Hi Danish=
,</div></div></div><div><br><br>&gt; Not tested on real hardware. Son, coul=
d you try it on your ixgbe host?<br><br>Thanks for the patch. I tested the =
fix on real ixgbe hardware, as a port<br>to 7.0.14, and it resolves the pro=
blem here.<br><br>Setup:<br>- NIC: Intel X520 10G SFP+, driver ixgbe, firmw=
are 0x80000656 (15.0.28).<br></div><div>tx-udp-segmentation, tx-udp_tnl-seg=
mentation,<br>tx-udp_tnl-csum-segmentation and tx-gso-partial are all on.</=
div><div><br>- Kernel: Proxmox VE 7.0.14-31-pve, which is 7.0.14 stable plu=
s distro<br>patches. It contains both commits named in your Fixes tags.<br>=
- A VXLAN device over the ixgbe port (the port is in a Linux bridge) and<br=
>a local sender using UDP_SEGMENT with 1200 byte segments. 150 sends per<br=
>case, alternating 5 full segments and 5 full segments plus a 700 byte<br>t=
ail, so 825 packets on the wire. IPv4 only.<br>- Capture with tcpdump on a =
second host in the same L2 segment, then the<br>inner UDP checksum of every=
 captured packet is verified.<br><br>What was tested:<br>- Your patch does =
not apply to 7.0.y, because 5329647dad (&quot;net: Use<br>helpers to get/se=
t UDP len tree-wide&quot;) is not there: newlen is still<br>__be16 and uh-&=
gt;len is assigned directly. I tested a manual port of the<br>net/ipv4/udp_=
offload.c part that keeps your logic unchanged. The port<br>is attached.<br=
>- With only the udp_offload.c part of 5329647dad applied first, your<br>pa=
tch applies as posted. I did not build that variant.<br>- The mpnic part wa=
s not tested, the driver is not in this tree.<br><br></div><div>Results, as=
 packets with a wrong inner UDP checksum out of 825 on the<br>wire, in the =
order: 7.0.14, 7.0.14 with the fix, 7.0.14 again.<br>- VXLAN noudpcsum, seg=
mented by the NIC: 750, 0, 750<br>- VXLAN udpcsum, segmented by the NIC: 75=
0, 0, 750<br>- VXLAN noudpcsum, tx-udp-segmentation off on the VXLAN device=
: 0, 0, 0<br>- VXLAN udpcsum, tx-udp-segmentation off on the VXLAN device: =
0, 0, 0<br>- VXLAN, single datagrams, no GSO: 0, 0, 0<br>- VXLAN, tx checks=
um offload off: 0, 0, 0<br><br>Notes:</div><div><br>- The fixed kernel was =
measured in two complete runs with the same<br>result. A few other runs on =
it captured nothing on the second host.<br>I believe that was my capture se=
tup, and they are not counted.<br>- In the two NIC segmented cases the NIC =
still does the segmentation with<br>the fix: 225 frames handed to the drive=
r become 825 packets on the wire.<br>- The outer UDP checksum was correct i=
n all udpcsum cases, with and<br>without the fix. Inner IP checksums were a=
lways correct.<br><br>Correction to my original report: I wrote that the se=
cond and later<br>segments are wrong. That was not accurate. On the unfixed=
 kernel every<br>segment cut by the NIC, including the first one, carries a=
 checksum that<br>is too large by exactly (segments - 1) x MSS, here 4 x 12=
00 =3D 4800 for a<br>5 segment skb. Only the short tail, which is sent as i=
ts own packet, is<br>correct. This matches your explanation that the checks=
um covers one<br>segment while the driver expects it to cover the whole skb=
.<br><br>For the udp_offload.c part, if the attached port looks right to yo=
u:<br><br>Tested-by: Phan Son &lt;<a href=3D"mailto:sonunix@gmail.com" targ=
et=3D"_blank">sonunix@gmail.com</a>&gt; # ixgbe X520, port to 7.0.14<br><br=
>An LLM was used to help with the port, the measurements and this mail.<br>=
<br>I can test a 7.0.y backport or a v2 on the same host if that helps.<br>=
<br>Thanks,<br>Son</div><div><br><div class=3D"gmail_extra"><div></div></di=
v></div><div>On Thu, Dec 24, 2026 05:58 PM, Danish Khateeb &lt;<a href=3D"m=
ailto:danishkhateeb03@gmail.com" target=3D"_blank">danishkhateeb03@gmail.co=
m</a>&gt; wrote:<br></div><div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">UDP GSO packets sent through a tunnel such as VXLAN can arrive with a=
<br>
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
lank">https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45=
uVw8cfZcA4eRA@mail.gmail.com/</a><br>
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
=C2=A0drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |=C2=A0 7 +++----<br>
=C2=A0net/ipv4/udp_offload.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 20 +++++++++++++++++---<br>
=C2=A02 files changed, 20 insertions(+), 7 deletions(-)<br>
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
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, u=
h-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0if (skb_is_gso(segs))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0mss *=3D skb_shinfo=
(segs)-&gt;gso_segs;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, o=
ldlen),<br>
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
-=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, u=
h-&gt;len), htons(newlen));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0newlen =3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0check =3D csum16_add(csum16_sub(uh-&gt;check, o=
ldlen), htons(len));<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 udp_set_len_short(uh, newlen);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 uh-&gt;check =3D check;<br>
<br>
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2<br>
-- <br>
2.98.0<br>
<br>
</blockquote></div><div></div>

--000000000000dd670406636d92a0--
