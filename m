Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE048606A684
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8AwSGBtf;
	dkim=permerror header.d=t4t.net header.i=@t4t.net header.a=rsa-sha1 header.s=fm3 header.b=wjIDPXRI;
	dkim=permerror header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha1 header.s=fm1 header.b=yQ/gafof
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D095960628;
	Sat,  2 Jan 2027 14:11:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gyyrQA_iEoqz; Sat,  2 Jan 2027 14:11:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4337C60619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899117;
	b=hyEbYZAoF4FMoca9/93eN5akp/WWO0UI7w6z6So9QuWitbFeVRxXkDDv0ONpW1pBCaa8
	 qrkaFk2ct8NOWeRHgBHx3YPmkeXlyN6pzBPAcVUu7Y5GPOnsr0xTTd90KPG+W+1a6l9k8
	 UL+fHGOYwiPW6UYazMDe5HkwFXFmimw7lboLhndvOv1pcylgg/EMF307EMkt3N//IvWD2
	 dYxQn66lUFTqI9gWFQWPknou8hSaSD4tS/aFx/TBII/Ty4RQKEi/SH6t99wsob5+4+r6u
	 ksBikz4pfiHsx3Acf/1fe8FgCqnU2EPQfryJeHO69aYIzBumDK4wwkFCeTiSaHQgcVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899117;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:DKIM2-Signature:
	 X-DKIM2-Info:Message-Instance:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=W5GFOIxsHGHlFB8KS1ppG8/cKqjle9ZjF1/awKv8I5k=;
	b=r2OaGc1/QS1dhIe3pib01naoyDTy21Ba1RZsHXHlUhVwtXIgbJuL5trFetJ+05ZXtgiF
	 tPokc1FUIaUOgAiqQoUr5Z/HZFZBWPVqhl+yLh0Yf/zNa7YTLul2wFAEROB2o/6UPppci
	 LA7OrOfT+x3kKhRaL4MS8h8Q+yDfLAvRkV2fFHqm24VNhSD7r5e9F7gt4T4TJRn0ZvXyq
	 kiv2sfnUoFc58oJishDnKCxVTBlDt56IOERu64IBAAqIAlsZramgNQRph8v1p18AmpAsF
	 OYEc0U1ixx0krYKUAl8+7ooZEFakw8j4/+ri49/p78KMRUphrA0tOmkwITM8e4u/T9A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899117;
	bh=W5GFOIxsHGHlFB8KS1ppG8/cKqjle9ZjF1/awKv8I5k=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=8AwSGBtfWHc4Su1n+UcOmlsKni6g90L7jZhEJGcb7aP2yQpBSraJ0BgSBW3Oteu5V
	 TsD53OMXFpAOAJLP3F5TVLikBA6l+xmvYz1ko/1R5YrjFoTqdApseIlYUiHOVV2sr1
	 oQXSCfs97G2GYMTVQGbgCs5h8O4aidgoCPNPM6KYL4IiEFENl6pR//jcMJW7FtJ/eb
	 PGC94TuMkm/ZDNekLGYYLNhB9JQvSBgk/eMbSqV1KWpfnhFiChdC/hz3Fx3otAvpmd
	 H16mqwngEwf4TZNKEtzSDajc5AipFYAHLVv4cgWF5Ii0iXRmzgnkFrECa3FecfFcSN
	 t4DK3RaOUrRsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4337C60619;
	Sat,  2 Jan 2027 14:11:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6EAD32DC
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 60961405DD
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cf43i4hStZhq for <intel-wired-lan@lists.osuosl.org>;
 Thu, 31 Dec 2026 21:16:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3F97B4062D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=103.168.172.145
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=103.168.172.145;
 helo=fout-a2-smtp.messagingengine.com; envelope-from=ellie@t4t.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net
 header.a=rsa-sha256 header.s=fm3 header.b=wjIDPXRI; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=yQ/gafof
Received: from fout-a2-smtp.messagingengine.com
 (fout-a2-smtp.messagingengine.com [103.168.172.145])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3F97B4062D
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 21:16:49 +0000 (UTC)
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
 by mailfout.phl.internal (Postfix) with ESMTP id EC4D3EC01F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 31 Dec 2026 16:10:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-03.internal (MEProxy); Thu, 31 Dec 2026 16:10:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
 :content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to; s=fm3; t=1798751407; x=1798837807; bh=W5GFOIxsHGHlFB8KS1ppG
 8/cKqjle9ZjF1/awKv8I5k=; b=wjIDPXRIeR8d++4pw0U42FxJrmSzopXTgCyWC
 22xqteXh+mHdtq+saQyAtXpyERTYUwrdriYMgRgR3VoLpWBeyd/LAiib9lFXGqXU
 bdOog2654Hkw2Ue4H1rNLeHKGKt/vhZEwKgLmwlohZTBS689tgOu8SJzCroYpSZ5
 0BgeZhLv2ZqtuZ6VGnxBaY8oF0XcVi9Sm0jU8XiQE12arD5DVeyiA/4GmEVAkKDf
 cNjKY9959+npD+vVBVOgC+bB0/tfCgYkiRf8SFyCR996DWp2ZXpfscgVRt5l2RFX
 RanH2J/lUYzKZYd8H3X2Pdcoubs2zbFxS9jJ6TwtXu7PeV4Hw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
 1798751407; x=1798837807; bh=W5GFOIxsHGHlFB8KS1ppG8/cKqjle9ZjF1/
 awKv8I5k=; b=yQ/gafofqL0zKQwtohNWT1KzoXF55IOA8KHlkPAGqbW1DUMZZSH
 kpGhsTh83zZjlFbQcfINsEnkwr+VR6pzCufgj7NaxHnaqFCuCemdyePSSu5QLDYo
 U74VDPtJwr/pwr7iHGSbRwdg5rQoNsYfLCAtgoWPWI3Z032kyEjK6bV2zziLRH9l
 hWmky6zyqphQpkce+wUlKM0NZiVvrpHIY1STmu6PCBcoYnVDsIjyZ05hbkXPMgvd
 Spy5QAL5z+GSsr95VmvantvOqydIm4PSSTVlXvGBPLgfR2VGNLyeKrjWONhgurEy
 ime0sNadQZvIBL0L3FL+XnLkVAWIp2xL1kg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798751407; d=t4t.net; mf=PGVsbGllQHQ0dC5uZXQ+;
 rt=PGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnPg==;
 s=fm3:rsa-sha256:aCsTx9L5UoJchinj7hJba2CgmCeOjPxv807KhWcJdvty74L
 Pzw0EXKPRLDlrSbFZ3C9XZraLmtWKlkvF3oiblfE2AqxLDJV1Na/ZUZeDcb3iqNY
 uGZq/1lYPyno0bNMUp0DwPjziY4EGImDwqy3uw/F1+ZTIY/yvaVWDNkKFoOLbgYD
 Xgivqo7pRJ8SSIRQ+rSWv3wubVktNR7c0IGvKL3Vzzle0fvpTYaW2LnNKJ8rkH1W
 CMON+eCBTFsMefUQAhlcBO4mqbXv7DQn1z0OQul8SayXtChw7kXr9rD4yoacqtpD
 MC875GNEPMrDNKtPAK07vY6TFADbl5Z3FVYwHhQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=9;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 message-id,mime-version,subject,to;
Message-Instance: m=1;
 h=sha256:JSBxuc1lbSO1fKESuQU6z1qtAgWRtMRHYoiHxm9TTbo=:g142xmfu75YdrEXErbQNy4xGU0TxZ37eOgcJtmvdooY=;
X-ME-Sender: <xms:r8Q2a2BhZtP5PUYn5vQVLWp8vc3JxFhZV6DzOcvrQFni7kG3iuGz-A>
 <xme:r8Q2a3BVAWgjiu5VCk38kXSE_fI6RBoedHWvNRMkTMZSgH6go5UKQjHWmP-DLQA52
 ykg8C0R2UgktXW0FRZkIEmzErdvZvx7QAPwLh-W4sWuUV7s0NsPpUIw>
X-ME-Received: <xmr:r8Q2a3kLfvfPe-jTXemxLzDZ-GI-AOQleFLZHLPb8J1gyJzDW9LtZDrblaDK21wQVtPYi-ft6-Wi9iYav7fVYZRNZw1enooXm6gAup-TxOZX2FdXcw>
X-ME-Proxy-Cause: dmFkZTGMHmhb4G8jszN+xN5OfC07Ou4E3iwJejM+B2kntAWcPDLPiPpZHUY9r80YegImnc
 FkSRHuc9KpvMPU3IfzNc0905YBd+RPUqNajLkWDdTwpqhOAUfIo0aSgSWKkSZb6OHNZlq0
 vkbluf0UL8Fs6vqfQWaLidmp8TNo9P9UbyqlpLl+QJJEPq7cv32ctq/6JOG8CMIZLe3wHM
 WNegsm9Y4UCEq2pe2kH8bibqWH+YYwSQxUbwQP7ZXUjbyXu2be3PqegADqXAE3uAcEPcB1
 RMOJwhK25NbQfxmaMXjyfEtY0XXRKoCs6qNlUiGKbzSg2FpwkTpqVs+C1qnPJAWqXedVJ2
 x85x4dDx10N/AnQOnIiH4A0GQ4kbCCbDOnyACAYRANXMiSSltXj3yJgjnMZPJ9DSy6RcdY
 j+DcHJpowmbNAGcZRsqHoiCvfSHoXYN28bpar7QvFvsu+R9XJPeLc1NjnO7l9/9XcT1Jgg
 aYawqoTA5RWwyP9bzItrHBQUWWUbWkn2AXyJx892L3y6BrJTF0U0Z6tm2j3wpYzduuYTHb
 9Dg7o/GJ/X6mXpfCXYx3zm2m0m96Hdy/I1yGfuKw2Q9KOS3gfE45IIVRpwzn3zLhmYYQp7
 HBqRhxWEaor0vFOAuNUKC8Aymu6xjLOIccaEe3csTFy6wPd+uHfZzQ3wiPnQ
X-ME-Proxy: <xmx:r8Q2a3jkLy4XeNh5QofIyHjis4ySkvmO5Rot1Die83KqQDm1WUQrpw>
 <xmx:r8Q2axj6NdrTnfN2dTrfTJPElygedFe4CKpg_DqTA8xIcX4yxkPLww>
 <xmx:r8Q2a5v_kmO3VcbuF-Y6-7lAqVqj_uIz_1DHUTCnl5O97QTeWipe6w>
 <xmx:r8Q2a5tkl0tgCRr5WgZsjrWs5wjZc3ioiqhhKOAL9sM4vFOFk82GeA>
 <xmx:r8Q2azp9Yx_-fvoz1J-8XLs4eum7OZKEzFTvkmkdzO8as_deP1p8Or9E>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:10:05 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net 0/2] ice: fix switchdev bridge port VLAN NULL deref
 and VF reset loss
Date: Thu, 31 Dec 2026 13:09:26 -0800
Message-ID: <20261231210928.37289-1-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This two-patch series fixes two closely related switchdev bridge port
VLAN bugs introduced by commit 2946204b3fa8 ("ice: implement bridge
port vlan") on Intel E810 hardware:

1. ops_unsupported is missing .clear_port_vlan = op_unsupported, causing
   a kernel NULL pointer dereference (RIP: 0x0) in
   ice_eswitch_br_clear_pvid() when a VF VSI's VLAN ops have been reset
   to ops_unsupported.

2. ice_eswitch_br_set_pvid() does not record the configured port VLAN in
   vf->port_vlan_info, so any subsequent VF reset (guest iavf reload,
   FLR, or host VF MAC change) clears the hardware port VLAN and leaves
   the VF transmitting untagged while port->pvid remains set -- which is
   also what causes ice_eswitch_br_clear_pvid() to hit ops_unsupported
   on teardown.

Both patches were tested on an E810-XXVDA2 (switchdev + 802.3ad VF LAG)
with Linux 6.18.71: VF resets now preserve hardware port VLAN isolation
and bridge VLAN deletion/teardown completes cleanly without oopsing.

base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3

Ellie Ford (2):
  ice: set clear_port_vlan in ops_unsupported
  ice: persist bridge port VLAN across VF resets

 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 34 +++++++++++++++++--
 .../net/ethernet/intel/ice/ice_vsi_vlan_ops.c |  1 +
 2 files changed, 33 insertions(+), 2 deletions(-)

-- 
2.56.1

