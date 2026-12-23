Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47AD606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 00:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cB4lNhbw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iww5g5/k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE42440C6F;
	Thu, 24 Dec 2026 00:51:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V3tNR9ZjDhZy; Thu, 24 Dec 2026 00:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0E41A40C70
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798073482;
	b=TdIHqrzlXRPFFWKhk8wo51hqPe6Ab2d7GCX7maqCkaeBQujVS16ra39UJg4n1wXhdboV
	 igvXL7YJMmOPKTQNEdRdnqk0OffmfMorI4PXnKBCjfUJr0JEouu0wz28OZ3u6BG52Fw7n
	 KkAoLVvCAS7NjdT8SOmZDCDQu7WLqDHzfk75cYz3Mg+YVGlGQDJPrJ5xuvFfaL1kpm269
	 07mwxyulbdJa9Wxb85C3lOiEPPhdsNhWj04YrVJHpAwGeatk47lfpdNuiPA0xz6R7a9v7
	 WnEsnjRT8IzXTtTXvx1MjiFjSP5DKlJ04Vir0EqgIWkYfIWZDDbWkbgswotZo7JoUFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798073482;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=1DoIRfIkrnVQ6dkTpCavCl5HlIlrXo30cJlR1AzuRSM=;
	b=AYsN6XlUmJxQP1bQ3C4nrZvC9gN5/xkwSg0psySJjeCOdxx03INxnRXGPDM/77lBm6NB
	 caYhkCLm2GCFkKxPTMQnzxnB1GN577QWlqO55cBkrbHo6wKD0EmQ4tHVekh2H1x76GqmB
	 k3ZsI+N505xe3YXkukcFKa+45hjoFzCzPdN6WzHYHp0xT66IgqSDwaUvn4mus+3e8/TVL
	 avnHuQSYLXpEjMKmRrorWFlcgm9vrZxP+8Uz4Tlhc71n2q1aOKg+jsuEPtizGWYg7SO+3
	 zNHTbS9ArJJ1x5eA2lbj1GjqgM++hHX3CfUowpZ/vrWM0dWCb98CfEdW4nT10CF0JZA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798073482;
	bh=1DoIRfIkrnVQ6dkTpCavCl5HlIlrXo30cJlR1AzuRSM=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=cB4lNhbwllh4GATHLcFl+OcqTiyGGKBMT2fO4YKymH3Knr5s0A7G2nlLu3f41iS4A
	 3b9I1cXLNXBeYLuA9lpsolSYu5NTisPZQ7Y77fqRtrL97tefteY1UnVo7cXyR+dSZK
	 TqtTMTozEOpESgAPUUufD5yk7T72W+DAudl0so5++fni0yoItRaCVP3PI6ih/E4NnJ
	 OLQ8YqFrHPeGcCLIDxuUw2jl3N24cMRz6G7KmEHERp9WQu67auB/O1SEP7vWETTrJ7
	 5PtjlYlHvOyowC/DJpNyCnrzzglyeXJa4KI8CtKo52MQNoBwaXyucrBZ6asFPRzZ/7
	 eq7tkljkc1jvw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0E41A40C70;
	Thu, 24 Dec 2026 00:51:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C8E722D
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 17:09:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0246C403F0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 17:09:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id If6uoxavXKu4 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 23 Dec 2026 17:09:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1E825403DE
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::929"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::929; helo=mail-ua1-x929.google.com;
 envelope-from=sonunix@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=iww5g5/k
Received: from mail-ua1-x929.google.com (mail-ua1-x929.google.com
 [IPv6:2607:f8b0:4864:20::929])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1E825403DE
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 17:09:28 +0000 (UTC)
Received: by mail-ua1-x929.google.com with SMTP id
 a1e0cc1a2514c-9a36929ff2fso558421241.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 23 Dec 2026 09:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798045767; x=1798650567; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1DoIRfIkrnVQ6dkTpCavCl5HlIlrXo30cJlR1AzuRSM=;
 b=iww5g5/khUoxRugc0g/DO4X7VFjmizp4A6kPpgcQqCrWMi2gm8lfSuCl0PWGNaYOeu
 uHDbmH6MbFdB+qUcK0NMynN7e31RAW+CrLcIEA65xwl76Gg3Ww2KYcVT+R1KbJMrUU4a
 3jCLWVcHlt654bpcvBfNaiM40oIqbDQocieOYJPMt0k8XtVRuz4Oyzwi0B0D32kwoon2
 XnB4Wawp0pYV+vzNwgIXfUWxPl3RQ4DkuSiyeLajPNz5FCZwilvBeSlPAnP7q0ta9ARg
 hmHDmqFIXqF+7rK9XzKUiOZRP5KrduXz5+Xj5uF0rrJTVFUDayMunmmj1QJO21WjsQZw
 W1cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798045767; x=1798650567;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1DoIRfIkrnVQ6dkTpCavCl5HlIlrXo30cJlR1AzuRSM=;
 b=gih8YYebRjetfiDWgx/NOwo0/AI7yeq5S3OJy7Ym4F6RzMinvJo4WQKXN9eoqGRoPU
 oTY/gyrelJOwFaxFBwJl3sUuUMVdmaeQRIDORQMFCj1aqu8zQXI+lcuMpb7NYmBLbzZd
 VHx0XumcJ/8tM/p5MBOWsK9Tm5QQzXW0o4ve7Q84+9CB4/Hmu6Zc56YpETwUH2QLP/sT
 6qIUIXxytuqIX7yVTBqef8htP0MHS67x+gODVjhMpMCpdMjkQoREv4WnTrWZ9wVOkRfC
 nqwt5M4ysKlnfWV9QLXftLaR/e59U6KDDwLmMzv2qfwZ0qRsZm5fr22QG2m9/mhk2HY3
 VADg==
X-Forwarded-Encrypted: i=1;
 AL+hErESSwSdL6zN6UkHVB8fvIv1KJTJhTxHa06VUA2vyoaMGIJyQ35iiY/Kd0+0f5Yk829vpQ488NQXFxTxXqhX5Nw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEwXW7qIcWAk8E8QeCJOM4VcKI8gve0q1p92sp7fb/XGQYuEoLn
 oufS0bVb8VI1+P7A/P00waDd5B1DBeE1IPU/7ZGnpF9S8dgdmM2vZbjdIIUB/d2IqJyT78NLRHx
 mvJwQhz68/u4MOt4XKUBwJhfykfLx6Nc=
X-Gm-Gg: AZFdTZcrkatGvMzLKWOwuL2gcHQOoK+pmg+ThUjFctH2BnU+gETZhchjB2EQ8HlPs3n
 824EiGENbXewVNlwMRhAyFkiqvf8eFivr+ydAcf0NokZbAk1daGOEz1e7qrM2RrlRvsMgz5ukm7
 gJZF/5afcsOYy1hXoOIoIL9WRU6Wqe7Y097vPlBpJF+Y//TIV/iEXcHUFk2JwQcgYyyUaIWbzJF
 zKYXk8VBrjBBmUdk6I1UszYDL0Vq7iSAbLnoINJ/62Zc7Vb+hybVltjq+UcCEgJy6ro2CNaZUsK
 dRu+avb3Lnsvvv4gPgUbgmpDY837FxYB5bZAnY+FtICSOoWjKOaqbgQRUSwsj7L9j5Rf3cB6K5I
 RaPMtp/omlP08Y02bm4PWL2o60EzBwTemU4TMay0Y7cNLEvhMlQXcjHjV5bKykOsA71luUBerJ1
 COLwk=
X-Received: by 2002:a05:6102:6444:b0:79c:99ea:2c9a with SMTP id
 ada2fe7eead31-7ddbffe5806mr2227118137.11.1798045767143; Wed, 23 Dec 2026
 09:09:27 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 23 Dec 2026 12:09:25 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Phan Son <sonunix@gmail.com>
Date: Wed, 23 Dec 2026 12:09:25 -0500
X-Gm-Features: Aa3M54rNjbft5uVaCYZyqwiDMoG4Bpy5QsdWTplguP4OfDQfwouKOhWyvIaQRqM
Message-ID: <CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com>
Subject: [REGRESSION] ixgbe: wrong inner UDP checksum for UDP GSO inside VXLAN
 since b10b446ce7ad
To: netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org
Cc: gal@nvidia.com, dtatulea@nvidia.com, willemb@google.com, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 jacob.e.keller@intel.com, kuba@kernel.org, regressions@lists.linux.dev
Content-Type: multipart/alternative; boundary="0000000000003d935f06635027eb"
X-Mailman-Approved-At: Thu, 24 Dec 2026 00:51:21 +0000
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000003d935f06635027eb
Content-Type: text/plain; charset="UTF-8"

Hi,

Since b10b446ce7ad ("udp: gso: Use single MSS length in UDP header for
GSO_PARTIAL"), UDP GSO packets carried in VXLAN and sent through ixgbe
appear to leave with a wrong inner UDP checksum.

Setup: Proxmox VE host, kernel 7.0.14-30-pve, ixgbe port. A KVM guest on
kernel 7.0 (virtio-net, tx-udp-segmentation on) sends QUIC. The path is
guest, tap, bridge, vxlan device, ixgbe.

Cause, from reading the code (not bisected):

- __udp_gso_segment() now leaves uh->len, and the length inside
uh->check, at one segment (8 + mss) for a GSO_PARTIAL skb.
- ixgbe_tso() still removes the length of the whole skb from the
checksum:
paylen = skb->len - l4_offset;
csum_replace_by_diff(&l4.udp->check, htonl(paylen));
- For a partial skb of k segments the checksum is therefore off by
(k - 1) * mss.

This matches the wire. On the receiving host 3232 packets had a bad
inner UDP checksum, and all 3232 were off by exactly n * mss, with n
between 1 and 5. In the same capture 2753 packets were correct. The
receiver's conntrack marks the bad ones INVALID and the firewall drops
them.

5f17ae0f595a and 78effd896eee keep the single segment length, and
ixgbe_tso() in mainline (checked 2026-12-23) still subtracts the full
length, so mainline looks affected too. I have not run a mainline
kernel. Other drivers that adjust the UDP checksum by the full payload
length for GSO_PARTIAL skbs may need the same check; I have only seen
this on ixgbe.

Workaround: ethtool -K <vxlan device> tx-udp-segmentation off. Bad
packets went from more than half to zero (0 of 5694).

I can test patches.

#regzbot introduced: b10b446ce7ad

Thanks,
Son

--0000000000003d935f06635027eb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>Since b10b446ce7ad (&quot;udp: gso=
: Use single MSS length in UDP header for<br>GSO_PARTIAL&quot;), UDP GSO pa=
ckets carried in VXLAN and sent through ixgbe<br>appear to leave with a wro=
ng inner UDP checksum.<br><br>Setup: Proxmox VE host, kernel 7.0.14-30-pve,=
 ixgbe port. A KVM guest on<br>kernel 7.0 (virtio-net, tx-udp-segmentation =
on) sends QUIC. The path is<br>guest, tap, bridge, vxlan device, ixgbe.<br>=
<br>Cause, from reading the code (not bisected):<br><br>- __udp_gso_segment=
() now leaves uh-&gt;len, and the length inside<br>  uh-&gt;check, at one s=
egment (8 + mss) for a GSO_PARTIAL skb.<br>- ixgbe_tso() still removes the =
length of the whole skb from the<br>  checksum:<br>    paylen =3D skb-&gt;l=
en - l4_offset;<br>    csum_replace_by_diff(&amp;l4.udp-&gt;check, htonl(pa=
ylen));<br>- For a partial skb of k segments the checksum is therefore off =
by<br>  (k - 1) * mss.<br><br>This matches the wire. On the receiving host =
3232 packets had a bad<br>inner UDP checksum, and all 3232 were off by exac=
tly n * mss, with n<br>between 1 and 5. In the same capture 2753 packets we=
re correct. The<br>receiver&#39;s conntrack marks the bad ones INVALID and =
the firewall drops<br>them.<br><br>5f17ae0f595a and 78effd896eee keep the s=
ingle segment length, and<br>ixgbe_tso() in mainline (checked 2026-12-23) s=
till subtracts the full<br>length, so mainline looks affected too. I have n=
ot run a mainline<br>kernel. Other drivers that adjust the UDP checksum by =
the full payload<br>length for GSO_PARTIAL skbs may need the same check; I =
have only seen<br>this on ixgbe.<br><br>Workaround: ethtool -K &lt;vxlan de=
vice&gt; tx-udp-segmentation off. Bad<br>packets went from more than half t=
o zero (0 of 5694).<br><br>I can test patches.<br><br>#regzbot introduced: =
b10b446ce7ad<br><br>Thanks,<br>Son</div></body></html>

--0000000000003d935f06635027eb--
