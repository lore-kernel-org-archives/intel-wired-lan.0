Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B13606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ae/sy6jt;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=gladysz.info header.i=@gladysz.info header.a=rsa-sha256 header.s=zmail header.b=aVjAFiFY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B847E406E0;
	Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FxjcTx1_Zm0m; Mon, 30 Nov 2026 16:22:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7C62406CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055729;
	b=dne7j1aeXg6ZwoHNet+Ofzp7IWTYpefRtLbkX3cWfsD0G3zrOzRN559VTMdhO+a9iaS5
	 GTUKYymUScbHEGxUjzqdBCPRlnS679yyEEiwWCfTsuIHbSLmzwdTGonM8kPKXxWBizGM6
	 fLdqfc1NlCj88IrdzmUWyfKGBb8oN0gwRvxL6vDsbooBOv4ujkm9BrNrKCPtfMefpV7fp
	 9tqGcHXPQBbKlkFl9V3F8yD6+oTL1bfLC8F58oxEZlW6jHbAW5LXMQ+ZZqezijneqR5VB
	 HIP09L4e24/auuUxdH6WmBJfE0CoSkCKicsZJ6hL2RbBXyd7NeSZ5eHN5OX/gPXZ7hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:X-ZohoMailClient:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xqaVM2qiVyDW5dE+bftCI1OjtIAPKHLJisjhhnrw7ac=;
	b=gejkRLHiyCNKqvV5UVrlcpKacpETQshCfR/kPNq3iA7OxPdqc3/m1jYKQmw4yt2ey1lW
	 0TG4LjxJG3gbvnm3Q9jT03DYHZtV8TXaeror9Ji8xRP5+ipE81KPrBXjZ4UfdUiTypLZo
	 A7cF39oJe4wLe/Sp2jTXqdl2UQhB+tLFAidRc0/DRFafb7ak8dH6Hiinauo99DoEw0wYE
	 3MvW7No8apQ5GdJxL60k5N7aJi1K7EVtyopNPaTkHPUL7Eq7hMkZT4TdaUeDpNKxjogZ1
	 /C6i1nG+xeLSJW0TjpyTvDP//tL3LugnhfXqGGvtM0+bOcWWW4V+G6y/eDxUXazxRrQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055729;
	bh=xqaVM2qiVyDW5dE+bftCI1OjtIAPKHLJisjhhnrw7ac=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ae/sy6jtlneNCtMDvTDDlbFQ176nXuNTE15yL38Fdlvwa/mSzLtA1umDS5y4RTEkI
	 bZZANNoM5eL1RomDjDx/6mIqri6ckyfu+BPwTsFPqQp87lN67dNhSfqsbWKOUlBbOL
	 Hx2b8y+0vC+t0UGM07XAY84za4qIQOGP6SdanyTkoDuhYsov3A5NL5vZBdg3dSjYYi
	 bwJLQDMouX7bv1hMo6564/V4BVZkqJl8nM9zPUF7nLcQjTg0yLx3ql4RQt8Mr4pqWr
	 YUdyC59fLWYmNYW97ZROU6xqYEkVeU3rvYyks2/v+vBtS2NG7pKcNng+5aEC8g3/mZ
	 NNZMMaVlLD9hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7C62406CD;
	Mon, 30 Nov 2026 16:22:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4914926D
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:35:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3AC0B60615
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:35:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MSSbg7OHzN-n for <intel-wired-lan@lists.osuosl.org>;
 Sun, 29 Nov 2026 08:35:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5F176060C
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=136.143.169.14
X-Greylist: delayed 908 seconds by postgrey-1.37 at util1.osuosl.org;
 Sun, 29 Nov 2026 08:35:17 UTC
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gladysz.info
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=gladysz.info header.i=@gladysz.info header.a=rsa-sha256
 header.s=zmail header.b=aVjAFiFY
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=136.143.169.14;
 helo=sender-op-o14.zoho.eu; envelope-from=info@gladysz.info;
 receiver=<UNKNOWN> 
Received: from sender-op-o14.zoho.eu (sender-op-o14.zoho.eu [136.143.169.14])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5F176060C
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 08:35:17 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=aVjAFiFYBf0HhP6fSZoTJJu4sF4iW/OcKpayU+OrB4EbSoiN3qJ4kd5TQZoRiCqqMNyaS9apDaPvsfXgyAHaSSKFBC9Tc56sJJouU80XOXLyH4/L2gBY1zo5DtnFn+68g4jJpw83efYGfQlaRnI0WMFYRVonVl0uvMX98CjonoE=;
 c=relaxed/relaxed; s=zmail; d=gladysz.info; v=1;
 bh=xqaVM2qiVyDW5dE+bftCI1OjtIAPKHLJisjhhnrw7ac=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 17959404031691005.5660331280035;
 Sun, 29 Nov 2026 09:20:03 +0100 (CET)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso3839279a12.2
 for <intel-wired-lan@lists.osuosl.org>; Sun, 29 Nov 2026 00:20:02 -0800 (PST)
X-Gm-Message-State: APuU4Z/W7qDozL6geSM0VAR6LC/FLM01Jtkb1kpwwQYCWzZ8JzuZz93w
 Wl/+jovSmu8g7TH9BfdDCvZeQmA3rOoaE4WCBWlkXGJUnwuk/R1mZj1cLP13VjsO18XCdmG3OiP
 BYx0VucuJdbb//lvFMUJvVCNGmx4R+lA=
X-Received: by 2002:a17:90b:2d8a:b0:3ab:413:49b6 with SMTP id
 98e67ed59e1d1-3b41c952eefmr29909564a91.41.1795940401377; Sun, 29 Nov 2026
 00:20:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?B?xYF1a2FzeiBHxYJhZHlzeg==?= <info@gladysz.info>
Date: Sun, 29 Nov 2026 08:19:49 +0000
X-Gmail-Original-Message-ID: <CAHZ=e73Jg_vKe32gBqpcLm5mLGX6X1rMKscLURbfMwXrHNSCZA@mail.gmail.com>
X-Gm-Features: Aa3M54qFtFhRhl-nXUygU_txZvspYAuWA31GbuXgaIVnf4J8lDuU8hA2eDPJCF8
Message-ID: <CAHZ=e73Jg_vKe32gBqpcLm5mLGX6X1rMKscLURbfMwXrHNSCZA@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2] igc: Disable PTM after the last device reset
 on remove
To: yifan2.li@intel.com
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000a979ad066165f513"
X-ZohoMailClient: External
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-0.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a979ad066165f513
Content-Type: text/plain; charset="UTF-8"

Hello Yifan,

I observed the same PTM request and containment sequence on an Intel I226-V
[8086:125c] rev 04 on a BKHD C246-NAS-ITX motherboard during PCI
passthrough to an OPNsense VM.

On 7.3.6-1-pve, as igc released the NIC at 04:00.0, root port 00:1c.0
logged an Unsupported Request and triggered DPC (status 0x1f01). The TLP
header was:

    0x34000000 0x04000052 0x00000000 0x00000000

This identifies a PTM request (0x52) from 04:00.0. About 14 ms later,
vfio-pci attempted to reset the NIC and found its PCI configuration space
inaccessible. The first VM start failed. On retry, the VM started, but the
guest driver failed to attach igc0.

Booting back into 7.0.14-30-pve restored passthrough and the 2.5 Gb/s WAN
link with the same hardware and VM configuration. I have not tested v2 on
this board.

Host and guest logs:
https://forum.proxmox.com/posts/877102/

Is v2 queued for mainline? Once merged, could you nominate the fix for the
7.3.y stable series?

Kind regards,
Lukasz

--000000000000a979ad066165f513
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">Hello Yifan,</div><div dir=3D"auto"><br=
></div><div dir=3D"auto">I observed the same PTM request and containment se=
quence on an Intel I226-V [8086:125c] rev 04 on a BKHD C246-NAS-ITX motherb=
oard during PCI passthrough to an OPNsense VM.</div><div dir=3D"auto"><br><=
/div><div dir=3D"auto">On 7.3.6-1-pve, as igc released the NIC at 04:00.0, =
root port 00:1c.0 logged an Unsupported Request and triggered DPC (status 0=
x1f01). The TLP header was:</div><div dir=3D"auto"><br></div><div dir=3D"au=
to">=C2=A0 =C2=A0 0x34000000 0x04000052 0x00000000 0x00000000</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">This identifies a PTM request (0x52) =
from 04:00.0. About 14 ms later, vfio-pci attempted to reset the NIC and fo=
und its PCI configuration space inaccessible. The first VM start failed. On=
 retry, the VM started, but the guest driver failed to attach igc0.</div><d=
iv dir=3D"auto"><br></div><div dir=3D"auto">Booting back into 7.0.14-30-pve=
 restored passthrough and the 2.5 Gb/s WAN link with the same hardware and =
VM configuration. I have not tested v2 on this board.</div><div dir=3D"auto=
"><br></div><div dir=3D"auto">Host and guest logs:</div><div dir=3D"auto"><=
a href=3D"https://forum.proxmox.com/posts/877102/">https://forum.proxmox.co=
m/posts/877102/</a></div><div dir=3D"auto"><br></div><div dir=3D"auto">Is v=
2 queued for mainline? Once merged, could you nominate the fix for the 7.3.=
y stable series?</div><div dir=3D"auto"><br></div><div dir=3D"auto">Kind re=
gards,</div><div dir=3D"auto">Lukasz</div></div>

--000000000000a979ad066165f513--
