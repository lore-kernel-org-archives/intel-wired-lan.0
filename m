Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53930606A685
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Xz+Xp+Ja;
	dkim=permerror header.d=t4t.net header.i=@t4t.net header.a=rsa-sha1 header.s=fm3 header.b=2pGYCUzO;
	dkim=permerror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha1 header.s=fm1 header.b=a86gWLf7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 360EB80880;
	Sat,  2 Jan 2027 14:11:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iUGfik9RexJl; Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A931F80965
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899115;
	b=hqm+T6g0ofCFITIXTVi65z9N4Rc3yU+Wh4K+oGoqH5RNALFFOa5INcjsAF71khxeqW5Q
	 X/EQZo/jkwozoKBYZ1eA8azaYp5F/8nk0Op6FhCh3s8Q227/0uhTo6kNfH6rwF73j6iSq
	 Ic+1yfkRxkcHQx9eBuG0BB6an7NLlCbCYYofCLDTrDowHClJmV1KmK82t7u+bgZoCnzsa
	 0m+RorOfOaecVudR/xn/+F6C/9woJirYkEa2pLUcknat0yCi7amIDn6PB+QPoIYt/p2iz
	 69+AwuXDEpyA4ZjkoEmCSkb5ye1VPkoy3LbT4cW0m7UrZ2mknF6dq0+m4XndpkZ+toQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 Received:Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:
	 DKIM2-Signature:X-DKIM2-Info:Message-Instance:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=LO9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=;
	b=hhWUtU3nkd0m/HmafHo02uTlneAy1TqFjEL4302S0aSCurE0+ZH0oTBtTbC2l1ZQnyG+
	 BXwmnE4XJxTNkfXni3ih9qDyUACM/qFLCQsIBbzluLiT/J5gRQ1rzaxJJe9OzpJQzVYL8
	 vA1GTXtWLfQ+ql3xgJQ+4JgLJ9FWjTNtC5819vwYkLd2G964LaqRA8X4bhsGoCkMnea/I
	 f0KG+Pl+8AYKbRuNKyaFsuWeXD75kQyI/KDFAMPbxND1FG37V8z3tU7ejwrHpkubNTa83
	 gyCF2qGuqH0YOV25XftC+8h1ryNWYAR46KCn+XThWt/xOw0uwiz8vZ2yk+iXsGQmwuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899115;
	bh=LO9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Xz+Xp+JankSorgcdxg771+gwz+vTvssT2j3dNQd7VTsXh08fl7zN4Yj5bK1xwlRph
	 yzcwfN2a0WuW8Ql4A1GsQboHWvLiBJU6/TU51WHfDOK6XlewP4V0RDBNr8tLvJVI+/
	 8R+j9suQkAdvmab8itJHoa0fQY2o76Xdi3nPOYf35wclhK03qq9+W7Fvvhd3stqz/m
	 wvJTs7XbG/eNbb8KDWyr6h0Z72qO7R5kVOoCtXWmtJ8DnNFDlCO3UqOfuzT8db1JCw
	 gY0Vstm9lWMpVAyo1EDzG8Mk6sS40zg8V2pdDj4PUXC43XcnDbSIsBh4q29L42rRnX
	 DU/ceSAfpLk1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A931F80965;
	Sat,  2 Jan 2027 14:11:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 94F902F5
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 85E8E40636
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JGMM_FTEpQdW for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 21:16:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 47636405DD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=103.168.172.145
X-Greylist: delayed 400 seconds by postgrey-1.37 at util1.osuosl.org;
 Thu, 31 Dec 2026 21:16:49 UTC
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net
 header.a=rsa-sha256 header.s=fm3 header.b=2pGYCUzO; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=a86gWLf7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=103.168.172.145;
 helo=fout-a2-smtp.messagingengine.com; envelope-from=ellie@t4t.net;
 receiver=<UNKNOWN> 
Received: from fout-a2-smtp.messagingengine.com
 (fout-a2-smtp.messagingengine.com [103.168.172.145])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 47636405DD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:49 +0000 (UTC)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
 by mailfout.phl.internal (Postfix) with ESMTP id 36338EC0227
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 16:10:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-01.internal (MEProxy); Thu, 31 Dec 2026 16:10:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
 :content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1798751412; x=
 1798837812; bh=LO9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=; b=2
 pGYCUzOAWuVy2nJRvnGvVJdLl19CmDKhius1OQSD1OtXb6VYQIdNeg8sCUYz2EV2
 lSYcoRO/zX7+Ahtlu3C1+d6Y+9k91DzvHcy1UXoH73gR9pDXGvukswmwJKMwLETT
 ZjxxyqlqVGwEKIz7prA91qyWWgx34cXuJhuNRXcT07lNi8DnOUgvV4jQBVVDadU7
 0zajSEDrQihz7sVHmbGPHh9iHYdUUDpfOkDikKAmP/yIblLU0XvsazQaqaH8mU+r
 Fq2SLZ/3B0/i0J5SeiiP6VjGOETHNNMOSUcF3ymHycVK4b9zm8QC59FV20N/iSi6
 GEPJF2EPfbIAvMwvHAGbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1798751412; x=1798837812; bh=L
 O9K+tsNrTvad0I4uM4RUw166B8KMljcKWaQxwr3CmE=; b=a86gWLf7Dtl3icxG/
 guYg0wIck6Ji9H83xBtN9/vGmhkoHhy9vUZitDRLDVTfe+mpV4NPw55lbE/2o04H
 F0zJLTKLXUz+swBRd69Aw64qYOOLyuF4vGnijD6T6WG50LZgm64/Klf3ZzUSc/rZ
 GdldWw7XeYJrMBi4XgSMOJ1s1wg+UT2u79wyX6FhExHaOHNQOVHDIpzWIUv7wAk2
 GkuUn9AxzDwvG84RGYgIR9QQ5MLWgemrq+Ja5e3DNxPlVWiuWE2lY4gJLBliPL3q
 pxApDiNiCtDsjxZVluyyZhGFVz0vf4iow08nrqstCtjUzQYycmoo0SJjmBRTicQm
 lQUGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798751412; d=t4t.net; mf=PGVsbGllQHQ0dC5uZXQ+;
 rt=PGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnPg==;
 s=fm3:rsa-sha256:nWBwHmFmrdLNn6BYRTtLMlF3EobKEH4LXQRUM2XM0XO0dF3
 Ei/rpEO3ijRHQUsh5/V3wW82BY/YoZRy2fIUTstj/wPW4QG5C+eLjPzmAbibe+YX
 uNakD7x9qEA064qlfvMIt0bb5KCttQElQmhyFUOO2CjUuJ9yewi9OulyHBp16Y2A
 fYq/EDtz1/MlVyvfNMZ12zJNy6akLLue118mW6XTjFLdldrAib3p7Mn/VCH46Hs8
 DvD+xPLZEFiSykyIoWE0dZvSpRUKP+JUAKQEHdF7jVP7d85zvOuVOIpFYwfhI/r+
 Eiy5fynE2dpO18wR+KDnzDzxnL2Kfk1AumuWN/Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:zfV6T2l/UZv4DRFvVvde6RbdjXCGlXuwoFIILrUp4QA=:hzAC/d/NzS3IL6kTM5fykuieU7BKkteO59rq4Wl6RtY=;
X-ME-Sender: <xms:tMQ2a_3NJT6R3lf_v4PUTtuIB1_As2a8M9DOrMjJ7dr7AJHBGG5C0w>
 <xme:tMQ2a0mi0x0Lh2df7uNzq6ibbNZtWPVVPv9dHA4REvFuFJT_AtRvhjKms42zzOGgi
 03H24x_-U8_c5vygFRzUQffwiPLHlSaLu1wnU7OqlfZXedZDglDbWSW>
X-ME-Received: <xmr:tMQ2a965H1nvRlqAlJtkLvUPOD1IQ7XZp0wJymYrUY-EV9hvLBxdt8qstgsJzGmH1vzPE0_SyETspmOZuE_bEvsi8zxE-ze_tbhD-NhYlRsEV0Vn8Q>
X-ME-Proxy-Cause: dmFkZTGtoovGSuI5n7p9TbfRyo3u7viQM6h/uOT9Q8ygAzM5PZVDTUOIwDtmINd9v590u5
 A/qaQPWatvCWMhfsr9DTq/2eWa61cpSku2O7rSQoUiCDFeNQyH3GWENHq2ORV6Yyvzt1w8
 Urpqj8nFK8UTV9BRSzKk6mSgO07wT6TFCenvhZUUtvvuyOxodktuh32Pe+vas6vsB08cCE
 kOrd+Cm9nb7ghFsDGqWnlYNicWFzC9rEvb1ty+g3FHjE/HvESQo47E2bzmImOuqeS/SMSa
 SZzKn9rvwACuIjrGe85ey+SRvdu7hdJpAzTsgMi4jlMFSs5wxCsSHVTZYq01wJQ90hOzAU
 YJEWSEqtZrzEvKcWsqodIx95Zgfd79IIXiQ7ar6gBymL5KAZrB/2FkloEMahiJgAl0Ki8y
 pABjKLfFHJ2y3dAO6yForaTc5PDNoiDcC/2Q/pjFuQCZM0J4eIr8j5B1w4PYE+/RP3o0bZ
 sG0XyrDnLc/OfpxiwaxfABTeAGPA3zJP75wDjjWagvOeICAZadZY3O5xrg1tqCMGontBoe
 4YKQMxaw2t4JtyJs3STTEJ7kkTMxCXGUYaPUduYATZ3ZkSqQHaaCMMVQV/kE0FRuMcmAd6
 HNwC2CIbEfK8dsJGhGzZCznlfEdQXga4tsLDL/QjIH4cUsuM80kydrZg7GJQ
X-ME-Proxy: <xmx:tMQ2a3nj0V00tDZJ4VQ857UAkQ-4ubTd0JRKYZy45jz-xkXW-oe0hg>
 <xmx:tMQ2a4VzNqBgWCpPUMBGm774bJH0621CuMUNkcTEajkIa6OxdyOwSQ>
 <xmx:tMQ2awShWpXE5wTrPsYL9AOkUfOBfNQKD2fJ8RlP6W6RwuS9yIikhw>
 <xmx:tMQ2a1B0Z7ORv435-7yhiFjEV1sDCFAScxfBftYgwbpFYgCnzd5jGA>
 <xmx:tMQ2a9qBrbDPXhWEHY_8Orf-vyv0qcDPMyN10kiLYLzCqtFPsAvC0fPN>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:10:10 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net 1/2] ice: set clear_port_vlan in ops_unsupported
Date: Thu, 31 Dec 2026 13:09:27 -0800
Message-ID: <20261231210928.37289-2-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231210928.37289-1-ellie@t4t.net>
References: <20261231210928.37289-1-ellie@t4t.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:46 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 2946204b3fa8 ("ice: implement bridge port vlan") added
clear_port_vlan to struct ice_vsi_vlan_ops, but omitted it from
ops_unsupported. As documented directly above ops_unsupported, every
entry in struct ice_vsi_vlan_ops must have an unsupported fallback so
callers receive -EOPNOTSUPP instead of dereferencing a NULL pointer.

In switchdev mode, if a VF with an offloaded bridge PVID resets while
vf->port_vlan_info is not set, ice_vf_vsi_init_vlan_ops() resets the
VSI's vlan_ops to ops_unsupported and leaves clear_port_vlan NULL. A
subsequent bridge VLAN removal or port teardown then calls
vlan_ops->clear_port_vlan(port->vsi) in ice_eswitch_br_clear_pvid() and
triggers a kernel NULL pointer dereference (RIP: 0x0).

Initialize ops_unsupported.clear_port_vlan to op_unsupported.

Fixes: 2946204b3fa8 ("ice: implement bridge port vlan")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
 drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
index 8c7a9b4..9e8c04a 100644
--- a/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
+++ b/drivers/net/ethernet/intel/ice/ice_vsi_vlan_ops.c
@@ -41,6 +41,7 @@ static struct ice_vsi_vlan_ops ops_unsupported = {
 	.ena_tx_filtering = op_unsupported,
 	.dis_tx_filtering = op_unsupported,
 	.set_port_vlan = op_unsupported_vlan_arg,
+	.clear_port_vlan = op_unsupported,
 };
 
 /**
-- 
2.56.1

