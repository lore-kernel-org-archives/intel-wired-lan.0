Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369AF606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vqHIseJB;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=fnt9+hUX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LizEWt5b
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 15F3160611;
	Sat,  2 Jan 2027 14:12:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id imMkgXwrkQRd; Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BEE92605DF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899126;
	b=svZQ79UZdJ4C3WLfXUFdkiHXPVRNNVw4Cy0kOrJu/Fd+yU935UKJd4rfeHC/9l803w9i
	 JJV2+Z2QRQZABqwtZzteD335OPege45O5LtcuSvoToSTzPP1zEG1Qss/fRFAgIUPAl3u4
	 3/4l5DP7SADUQpusL39ioINKWbOAgX1BH6JZllaSWxcCIEpRLaGAVGlW7ukBSnodoPImB
	 M6tUrXlW/6EyK7JfPjXAR1BPqa+bRuZ+8ABAcP5qUs1JARm8rAKcnH2TcGdCtdQC3yskN
	 66IBlJqdr+RZJGY6GDE5xH1RDEv+x4RnXcBMYeTujiu66Oc+IIpyvKcZ/RGRp3nN2fg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:DKIM-Signature:X-DKIM2-Info:DKIM2-Signature:
	 X-DKIM2-Info:Message-Instance:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=E2b6qyohzJVJRSny9e99md0XmLEMD6VQMwhiFKdeogA=;
	b=b9sbwA9JNM8y1E7vL9KdGnELulR6hQTLtmly19WCFmjabXq0j9KT1/LDadJqXzkgn0hK
	 121g0g38/PuaD+5tkQZcaT6TVmSejCjJMoxNxsSpaEV0eaqjuejN/HE8fT3qS4esCT7u/
	 cS2htAEDiQDt0DHA1yAZUhomDfbEE492/j446n/i3pwjWtJEaiKPM9hI216kWWqBeuu8A
	 vUwfhd5FuFNBGn0DQGGfGjj4n/Wf3VO8M25l6jtHz/EHZHmZLH9Fk55jd3ZPUsX/VF9lk
	 BsI6szRBlZIu1tUV3G9hM86iavxaELNj8JeglWsMCjQBo2HV6hYC3/1L09VkP8/Bmdg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=fnt9+hUX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LizEWt5b;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899126;
	bh=E2b6qyohzJVJRSny9e99md0XmLEMD6VQMwhiFKdeogA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vqHIseJB2N1P2/YkNWExAx93awzwNylqwITwJnYXMEZsezl4RqXMBnZfu8IoptPWA
	 eWyGRzmWvOsdMdRbEYFUgNyoVlEQkxa9vofWFwIK9SOkV1lubbeFkzwSlzClaCavSN
	 54E0DJ7DCWZkEXkDbxCo+xjUnIwhqG1DbtioWZQTicD/Vf10k2Tca3p1AafXeizBUO
	 T35n1jmUImOKQPatQyz1yzzHSVqL6K+L7EXheEOz4kEpKVsQqM60K89xg2+WMNt+EY
	 U5KhtWfVHHvY8Rc7xg5j2Qau2i0DOY3H0Mu2uMpfNxxdJUfExeEQgAhKigDkk+dGqS
	 ZPRbt16xaa4IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BEE92605DF;
	Sat,  2 Jan 2027 14:12:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C3D42DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2DF526063F
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 65Z-zljisb28 for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 00:49:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2F3536061F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=103.168.172.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=103.168.172.151;
 helo=fout-a8-smtp.messagingengine.com; envelope-from=ellie@t4t.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net
 header.a=rsa-sha256 header.s=fm3 header.b=fnt9+hUX; 
 dkim=pass (2048-bit key,
 unprotected) header.d=messagingengine.com header.i=@messagingengine.com
 header.a=rsa-sha256 header.s=fm1 header.b=LizEWt5b
Received: from fout-a8-smtp.messagingengine.com
 (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2F3536061F
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 00:49:13 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.phl.internal (Postfix) with ESMTP id 2D49EEC02CE
 for <intel-wired-lan@lists.osuosl.org>; Fri,  1 Jan 2027 19:49:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-04.internal (MEProxy); Fri, 01 Jan 2027 19:49:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
 :content-transfer-encoding:content-type:date:date:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1798850953; x=
 1798937353; bh=E2b6qyohzJVJRSny9e99md0XmLEMD6VQMwhiFKdeogA=; b=f
 nt9+hUXahYfE4iSzmjTsUxPs2zCwuD9WYlRsnrU3YfZwNapYK2zbkHqB2ggRQQcM
 KUDZl0bnLV++iHv42TMEyVQbYkGRHw6iAlzBpNDai2I5L5vISMap6cl+B16WHLPP
 89nKv9JLuT/esxGUtT9ZSiCB12ersztD3L7J9bHyHPd1iHmSgMaPUhesVMG5NE2l
 A2b4Jq8Lv2zH3EZfSeEG205aMLBdQrXBt9PiHcn+OuAQPHEKCIgeVpA5EkA8fCU4
 pzF9B2HRj2Hyqjb11QH+mnaRvrAdyyztHgTshFQ1lpD2G4MWESV6eXJW9LZVXGgu
 V2EcdF3VUYPYgur08UMlQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1798850953; x=1798937353; bh=E
 2b6qyohzJVJRSny9e99md0XmLEMD6VQMwhiFKdeogA=; b=LizEWt5bD83pGRgvk
 K2vAvUpI8YYQ/wNPvwIi1Y+LpwunEHcd4tOCCEja5WUShBvo88MGicV5NU9PjtqP
 SNUPoKX2YubNn/Tdqk7FAtgwYK0f2z6N8HIpcsr9XJtNnrllfkyO2M92RjgTA6et
 hpTlah1Ltb6xAzeqX+huuAU71eJJCl9PiXYbaVKH3oGaR7xeqvNeG+Ehx2DWXxga
 mqX7bBkWej1eHlsJQG9FnRX7LXcXbMka4eJUhzepwn7G9xglgTf3XGCDN0I7VOiF
 i9LDlVpEsgYd+DQ1j2jeZ3pRjHVTEvqcAM8SiMFqCijnkzkK6yB11vqbIbr4B4m4
 N5I7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798850953; d=t4t.net; mf=PGVsbGllQHQ0dC5uZXQ+;
 rt=PGludGVsLXdpcmVkLWxhbkBsaXN0cy5vc3Vvc2wub3JnPg==;
 s=fm3:rsa-sha256:1VHiYnFJjVVTvvtQkxPPfEHS4ATRtBekF8GLwdWGRV/REFR
 9D9ICo1FoZrSGIdVOc118dbv9upSnGgPWqpPepawF9s3DfNJ0/kwefVh8/tovm5m
 FW1yEAJ6Xih8/7Lqf7U2+b64NRcrRbWlFOXRIHg2sYYiMY9vOie4iqxSynpgVYkO
 hJsqgj/M19NeOzekUXc/aZ/tVA0P6OAZ+/rkKxzIHBGIZw6doPEAkS0VQggtBKmg
 GQKxCHoLto78KijoloZknbBRC6bNVRcSLLONjCh6Vppt6UpLJb0S660BjaQ9hEto
 r2D6Rv3k2gQ5dqB+D4ML+dgzkaoH760MEbTmFEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:B8eOMrvll7Fx25X4mLWMAyn85GZbLmca057uW8hoTj8=:a9QoSv2h4RljVvDHyBDJwyQ1gpC2dRpZe89x+0aNasI=;
X-ME-Sender: <xms:iUk4a15ILEvDZhexZJRwnS4BMQh_X_WF1N0l1TtgHh1OpN8I38-fkA>
 <xme:iUk4a5bj9GoQwmD8T13U9PFmIoLaQc7SbeJFVXr0lxuuaBPcrpYSIjCGjLtJiYRD8
 k9qMXL0FsmaD46IYif3SQUv1ZX6aAx4UdEKShwQ9Il-5mHaXn2mOA>
X-ME-Received: <xmr:iUk4a6e17wk0bHXnstBXYxaFroin7PAC2DSXE32cRml3Gqsjvz8_9ooKa_INLo7DmmK-snHOKOcoW8InET4WDB_ssWaVRHHOwJ833Hf254NGFEf9NA>
X-ME-Proxy-Cause: dmFkZTFVnOVNqxhkNMd4UJVL+50XbQ0QZxeXjHTW6/lzCDZJUhxDuI1L/YeNYug/tO2H+3
 oYaxYmqpRyYqPz4NnkZbm75Y3AmIwAnSjIOw/Fp98vRvddknG5wbTMpLnBRkWiYwgcgyIU
 cEwC3Wg20P9IDRiQqVW+ahGpjnMeQjWFdtDMibYU66zmi5q8wQtB0KUEqC76sorwVWuJWa
 KFQX/X51L3yWU6xjOLh9PCyZgYSPP+sMnmDJ28T5CesvSiFtnxLl10Xxaf0XQNleYxrKOI
 5fwHZ9VhD9QRrNZk14kNFUFKCYzYloLGc92MNTewOSWJr4JJuPWA+j01wNnE+C4l+GPQkl
 AgYyyFDqczpp2IOhNChiJ2IQS3rM5gQmwdhWUhnK+L3GAeOP/o84nStMzt6rcZ8cCEBl7D
 EcFRdlk6eCPahD9yVZUBek/2oSPTePavEUmcNZMd7wyetNp1n8cKf2s20jTxZSvPvarOmu
 wfzNukptFieZPSYvl4gRRoclT1pLQ9Md6BUoPkS9RwWTNf9FUtbnqOPzaGiOL49ZG5xcwa
 82GomGV/Ap5rKsWt+XG/+MPpsqbagtPd4m3ABTBqEInZoPJqaPqMnlG5C4pAvO7U3PEjHh
 TQK90A3AFtdFSeHHs2eNktTkdi5lRj/XqJGWrQbGsRqtVGqF1k4h/285W9QQ
X-ME-Proxy: <xmx:iUk4aw6u4u3tfan9mYLGuCOIkr5UUQW-Vb4_Q4QJrFd7a_0VuD3gyg>
 <xmx:iUk4a_aSugQt17b4ipl7n2VE8YSx6-ro4y6XbyOJpNp1p8kIUI5Ayw>
 <xmx:iUk4ayGKBxCyUSjL_tFRYtxCAEqvvqRebVh8N2IE0Chok1MiE_c1gQ>
 <xmx:iUk4a6nDMlV57HGrTx2yHOGObrP5Kqr5ANFra4h5Xl1QJyIe4qgVkA>
 <xmx:iUk4axBOVDwX-_HtyhmbMnOyi2rwngn_RQLfD_1_M-6_DAEu5RaHCFSh>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 1 Jan 2027 19:49:11 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net v2 2/2] ice: restore switchdev bridge port VLAN across
 VF resets
Date: Fri,  1 Jan 2027 16:48:55 -0800
Message-ID: <20270102004855.64672-3-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102004855.64672-1-ellie@t4t.net>
References: <20270102004855.64672-1-ellie@t4t.net>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ice_eswitch_br_set_pvid() programs a VF VSI's hardware port VLAN and
saves the VID in port->pvid, but nothing re-applies that PVID after a
VF reset.

When a single VF resets (guest iavf reload, FLR, or host VF MAC change),
ice_vf_reconfig_vsi() resets the VSI's VLAN ops to non-port-VLAN mode,
ice_vf_rebuild_host_vlan_cfg() clears the hardware port VLAN, and
ice_eswitch_update_repr() calls ice_eswitch_cfg_vsi(), which strips all
switch filters and installs VLAN 0. port->pvid still records the old
VID, so VF traffic starts leaking out untagged and later bridge teardown
runs against non-port-VLAN ops.

Restore port->pvid in ice_eswitch_update_repr() right after
ice_eswitch_cfg_vsi() succeeds so the restored PVID filter is not wiped
by ice_remove_vsi_fltr(). Keeping the bridge PVID out of
vf->port_vlan_info leaves ndo_get_vf_config (IFLA_VF_VLAN) unchanged
and lets ice_vf_vsi_init_vlan_ops() run ice_port_vlan_off() before
ice_vf_vsi_enable_port_vlan(), so del_vlan stays set for teardown.

Because ice_eswitch_update_repr() runs under vf->cfg_lock without RTNL,
serialize repr->br_port updates and bridge PVID changes with
vf->cfg_lock (matching the RTNL -> vf->cfg_lock order used by VF NDOs),
check ice_check_vf_ready_for_cfg_locked() in ice_eswitch_br_set_pvid(),
and guard vsi->vf access on vsi->type == ICE_VSI_VF since vsi->vf shares
a union with vsi->sf. Roll back port VLAN state if set_port_vlan() or
add_vlan() fails, and reject conflicting legacy vs. bridge port VLANs
with -EBUSY in both ice_eswitch_br_set_pvid() and
ice_set_vf_port_vlan().

Fixes: 2946204b3fa8 ("ice: implement bridge port vlan")
Signed-off-by: Ellie Ford <ellie@t4t.net>
---
Changes in v2:
- Restore port->pvid in ice_eswitch_update_repr() after
  ice_eswitch_cfg_vsi() instead of storing it in vf->port_vlan_info,
  addressing the Sashiko review comments
  (https://lore.kernel.org/all/sashiko-outbox-295031@kernel.org/):
  PVID filter wiped by ice_eswitch_cfg_vsi(), IFLA_VF_VLAN /
  ndo_set_vf_vlan conflicts (now returning -EBUSY on both sides),
  missing del_vlan after reset, and vf->cfg_lock / VF readiness checks.

 drivers/net/ethernet/intel/ice/ice_eswitch.c  |  42 +++++-
 drivers/net/ethernet/intel/ice/ice_eswitch.h  |   7 +
 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 124 ++++++++++++++++--
 .../net/ethernet/intel/ice/ice_eswitch_br.h   |   2 +
 drivers/net/ethernet/intel/ice/ice_sriov.c    |  10 +-
 drivers/net/ethernet/intel/ice/ice_vf_lib.h   |   6 +
 6 files changed, 177 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.c b/drivers/net/ethernet/intel/ice/ice_eswitch.c
index 36b5612..262bce3 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch.c
@@ -204,6 +204,7 @@ void ice_eswitch_decfg_vsi(struct ice_vsi *vsi, const u8 *mac)
  */
 void ice_eswitch_update_repr(unsigned long *repr_id, struct ice_vsi *vsi)
 {
+	struct ice_esw_br_port *br_port;
 	struct ice_pf *pf = vsi->back;
 	struct ice_repr *repr;
 	int err;
@@ -218,18 +219,31 @@ void ice_eswitch_update_repr(unsigned long *repr_id, struct ice_vsi *vsi)
 	repr->src_vsi = vsi;
 	repr->dst->u.port_info.port_id = vsi->vsi_num;
 
-	if (repr->br_port)
-		repr->br_port->vsi = vsi;
+	br_port = repr->br_port;
+	if (br_port) {
+		if (vsi->type == ICE_VSI_VF && vsi->vf)
+			lockdep_assert_held(&vsi->vf->cfg_lock);
+		br_port->vsi = vsi;
+	}
 
 	err = ice_eswitch_cfg_vsi(vsi, repr->parent_mac);
-	if (err)
+	if (err) {
 		dev_err(ice_pf_to_dev(pf), "Failed to update VSI of port representor %d",
 			repr->id);
+	} else if (br_port && br_port->pvid) {
+		err = ice_eswitch_br_restore_pvid(br_port);
+		if (err)
+			dev_err(ice_pf_to_dev(pf),
+				"Failed to restore PVID %u of port representor %d, error %d\n",
+				br_port->pvid, repr->id, err);
+	}
 
 	/* The VSI number is different, reload the PR with new id */
 	if (repr->id != vsi->vsi_num) {
 		xa_erase(&pf->eswitch.reprs, repr->id);
 		repr->id = vsi->vsi_num;
+		if (br_port)
+			br_port->repr_id = repr->id;
 		if (xa_insert(&pf->eswitch.reprs, repr->id, repr, GFP_KERNEL))
 			dev_err(ice_pf_to_dev(pf), "Failed to reload port representor %d",
 				repr->id);
@@ -237,6 +251,28 @@ void ice_eswitch_update_repr(unsigned long *repr_id, struct ice_vsi *vsi)
 	}
 }
 
+/**
+ * ice_eswitch_vf_has_br_pvid - check if VF representor has a bridge PVID
+ * @pf: pointer to the PF structure
+ * @vf: pointer to the VF structure
+ *
+ * Context: vf->cfg_lock must be held by the caller.
+ * Return: true if the VF representor is attached to an eswitch bridge with
+ * a non-zero PVID, false otherwise.
+ */
+bool ice_eswitch_vf_has_br_pvid(struct ice_pf *pf, struct ice_vf *vf)
+{
+	struct ice_repr *repr;
+
+	lockdep_assert_held(&vf->cfg_lock);
+
+	if (!ice_is_switchdev_running(pf))
+		return false;
+
+	repr = ice_repr_get(pf, vf->repr_id);
+	return repr && repr->br_port && repr->br_port->pvid;
+}
+
 /**
  * ice_eswitch_port_start_xmit - callback for packets transmit
  * @skb: send buffer
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch.h b/drivers/net/ethernet/intel/ice/ice_eswitch.h
index 5c7dcf2..ec251f5 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch.h
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch.h
@@ -20,6 +20,7 @@ ice_eswitch_mode_set(struct devlink *devlink, u16 mode,
 bool ice_is_eswitch_mode_switchdev(struct ice_pf *pf);
 
 void ice_eswitch_update_repr(unsigned long *repr_id, struct ice_vsi *vsi);
+bool ice_eswitch_vf_has_br_pvid(struct ice_pf *pf, struct ice_vf *vf);
 
 void ice_eswitch_stop_all_tx_queues(struct ice_pf *pf);
 
@@ -60,6 +61,12 @@ ice_eswitch_set_target_vsi(struct sk_buff *skb,
 static inline void
 ice_eswitch_update_repr(unsigned long *repr_id, struct ice_vsi *vsi) { }
 
+static inline bool
+ice_eswitch_vf_has_br_pvid(struct ice_pf *pf, struct ice_vf *vf)
+{
+	return false;
+}
+
 static inline int ice_eswitch_mode_get(struct devlink *devlink, u16 *mode)
 {
 	return DEVLINK_ESWITCH_MODE_LEGACY;
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
index 6d07c15..99ccf5a 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.c
@@ -606,12 +606,51 @@ ice_eswitch_br_vlan_filtering_set(struct ice_esw_br *bridge, bool enable)
 		bridge->flags &= ~ICE_ESWITCH_BR_VLAN_FILTERING;
 }
 
+static struct ice_vf *ice_eswitch_br_vsi_to_vf(struct ice_vsi *vsi)
+{
+	return vsi && vsi->type == ICE_VSI_VF ? vsi->vf : NULL;
+}
+
+static int
+ice_eswitch_br_program_pvid(struct ice_vsi *vsi, struct ice_vlan *port_vlan)
+{
+	struct device *dev = ice_pf_to_dev(vsi->back);
+	struct ice_vsi_vlan_ops *vlan_ops;
+	int err;
+
+	ice_vf_vsi_enable_port_vlan(vsi);
+
+	vlan_ops = ice_get_compat_vsi_vlan_ops(vsi);
+	err = vlan_ops->set_port_vlan(vsi, port_vlan);
+	if (err) {
+		ice_vf_vsi_disable_port_vlan(vsi);
+		return err;
+	}
+
+	err = vlan_ops->add_vlan(vsi, port_vlan);
+	if (err) {
+		if (vlan_ops->clear_port_vlan(vsi))
+			dev_err(dev,
+				"Failed to roll back port VLAN %u on VSI %u\n",
+				port_vlan->vid, vsi->idx);
+		else
+			ice_vf_vsi_disable_port_vlan(vsi);
+		return err;
+	}
+
+	return 0;
+}
+
 static void
 ice_eswitch_br_clear_pvid(struct ice_esw_br_port *port)
 {
 	struct ice_vlan port_vlan = ICE_VLAN(ETH_P_8021Q, port->pvid, 0);
+	struct ice_vf *vf = ice_eswitch_br_vsi_to_vf(port->vsi);
 	struct ice_vsi_vlan_ops *vlan_ops;
 
+	if (vf)
+		mutex_lock(&vf->cfg_lock);
+
 	vlan_ops = ice_get_compat_vsi_vlan_ops(port->vsi);
 
 	vlan_ops->del_vlan(port->vsi, &port_vlan);
@@ -620,6 +659,9 @@ ice_eswitch_br_clear_pvid(struct ice_esw_br_port *port)
 	ice_vf_vsi_disable_port_vlan(port->vsi);
 
 	port->pvid = 0;
+
+	if (vf)
+		mutex_unlock(&vf->cfg_lock);
 }
 
 static void
@@ -651,13 +693,48 @@ static void ice_eswitch_br_port_vlans_flush(struct ice_esw_br_port *port)
 		ice_eswitch_br_vlan_cleanup(port, vlan);
 }
 
+/**
+ * ice_eswitch_br_restore_pvid - restore bridge PVID after VF VSI reset
+ * @port: bridge port whose PVID should be re-applied
+ *
+ * A VF reset reinitializes the VSI's VLAN ops and ice_eswitch_cfg_vsi()
+ * removes all switch filters on the VSI. Re-program the bridge PVID
+ * afterward so hardware port VLAN isolation persists across VF resets.
+ *
+ * Context: vf->cfg_lock must be held for VF representors.
+ * Return: 0 on success, negative error code on failure.
+ */
+int ice_eswitch_br_restore_pvid(struct ice_esw_br_port *port)
+{
+	struct ice_vlan port_vlan = ICE_VLAN(ETH_P_8021Q, port->pvid, 0);
+	struct ice_vf *vf = ice_eswitch_br_vsi_to_vf(port->vsi);
+	struct device *dev = ice_pf_to_dev(port->vsi->back);
+
+	if (port->type != ICE_ESWITCH_BR_VF_REPR_PORT || !port->pvid)
+		return 0;
+
+	if (!vf)
+		return -EINVAL;
+
+	lockdep_assert_held(&vf->cfg_lock);
+
+	if (ice_vf_is_port_vlan_ena(vf)) {
+		dev_err(dev,
+			"VF %u has port VLAN %u configured, not restoring bridge PVID %u\n",
+			vf->vf_id, ice_vf_get_port_vlan_id(vf), port->pvid);
+		return -EBUSY;
+	}
+
+	return ice_eswitch_br_program_pvid(port->vsi, &port_vlan);
+}
+
 static int
 ice_eswitch_br_set_pvid(struct ice_esw_br_port *port,
 			struct ice_esw_br_vlan *vlan)
 {
 	struct ice_vlan port_vlan = ICE_VLAN(ETH_P_8021Q, vlan->vid, 0);
+	struct ice_vf *vf = ice_eswitch_br_vsi_to_vf(port->vsi);
 	struct device *dev = ice_pf_to_dev(port->vsi->back);
-	struct ice_vsi_vlan_ops *vlan_ops;
 	int err;
 
 	if (port->pvid == vlan->vid || vlan->vid == 1)
@@ -674,21 +751,35 @@ ice_eswitch_br_set_pvid(struct ice_esw_br_port *port,
 		return -EEXIST;
 	}
 
-	ice_vf_vsi_enable_port_vlan(port->vsi);
+	if (vf) {
+		mutex_lock(&vf->cfg_lock);
 
-	vlan_ops = ice_get_compat_vsi_vlan_ops(port->vsi);
-	err = vlan_ops->set_port_vlan(port->vsi, &port_vlan);
-	if (err)
-		return err;
+		err = ice_check_vf_ready_for_cfg_locked(vf);
+		if (err)
+			goto err_unlock;
+
+		if (ice_vf_is_port_vlan_ena(vf)) {
+			dev_info(dev,
+				 "VF %u has port VLAN %u configured, remove it before adding bridge PVID %u\n",
+				 vf->vf_id, ice_vf_get_port_vlan_id(vf),
+				 vlan->vid);
+			err = -EBUSY;
+			goto err_unlock;
+		}
+	}
 
-	err = vlan_ops->add_vlan(port->vsi, &port_vlan);
+	err = ice_eswitch_br_program_pvid(port->vsi, &port_vlan);
 	if (err)
-		return err;
+		goto err_unlock;
 
 	ice_eswitch_br_port_vlans_flush(port);
 	port->pvid = vlan->vid;
 
-	return 0;
+err_unlock:
+	if (vf)
+		mutex_unlock(&vf->cfg_lock);
+
+	return err;
 }
 
 static struct ice_esw_br_vlan *
@@ -899,11 +990,16 @@ ice_eswitch_br_port_deinit(struct ice_esw_br *bridge,
 	if (br_port->type == ICE_ESWITCH_BR_UPLINK_PORT && vsi->back) {
 		vsi->back->br_port = NULL;
 	} else {
+		struct ice_vf *vf = ice_eswitch_br_vsi_to_vf(vsi);
 		struct ice_repr *repr =
 			ice_repr_get(vsi->back, br_port->repr_id);
 
+		if (vf)
+			mutex_lock(&vf->cfg_lock);
 		if (repr)
 			repr->br_port = NULL;
+		if (vf)
+			mutex_unlock(&vf->cfg_lock);
 	}
 
 	xa_erase(&bridge->ports, br_port->vsi_idx);
@@ -942,7 +1038,15 @@ ice_eswitch_br_vf_repr_port_init(struct ice_esw_br *bridge,
 	br_port->vsi_idx = br_port->vsi->idx;
 	br_port->type = ICE_ESWITCH_BR_VF_REPR_PORT;
 	br_port->repr_id = repr->id;
-	repr->br_port = br_port;
+	{
+		struct ice_vf *vf = ice_eswitch_br_vsi_to_vf(br_port->vsi);
+
+		if (vf)
+			mutex_lock(&vf->cfg_lock);
+		repr->br_port = br_port;
+		if (vf)
+			mutex_unlock(&vf->cfg_lock);
+	}
 
 	err = xa_insert(&bridge->ports, br_port->vsi_idx, br_port, GFP_KERNEL);
 	if (err) {
diff --git a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h b/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
index 66a2c80..c3b459f 100644
--- a/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
+++ b/drivers/net/ethernet/intel/ice/ice_eswitch_br.h
@@ -113,6 +113,8 @@ static inline bool ice_eswitch_br_is_vid_valid(u16 vid)
 	return vid > 1;
 }
 
+int
+ice_eswitch_br_restore_pvid(struct ice_esw_br_port *port);
 void
 ice_eswitch_br_offloads_deinit(struct ice_pf *pf);
 int
diff --git a/drivers/net/ethernet/intel/ice/ice_sriov.c b/drivers/net/ethernet/intel/ice/ice_sriov.c
index 33f54c9..a3020f6 100644
--- a/drivers/net/ethernet/intel/ice/ice_sriov.c
+++ b/drivers/net/ethernet/intel/ice/ice_sriov.c
@@ -1348,7 +1348,7 @@ out_put_vf:
  * Return: 0 if the VF can still be configured, -EINVAL if it is disabled or
  * -EBUSY if it is in reset.
  */
-static int ice_check_vf_ready_for_cfg_locked(struct ice_vf *vf)
+int ice_check_vf_ready_for_cfg_locked(struct ice_vf *vf)
 {
 	lockdep_assert_held(&vf->cfg_lock);
 
@@ -1828,6 +1828,14 @@ ice_set_vf_port_vlan(struct net_device *netdev, int vf_id, u16 vlan_id, u8 qos,
 	if (ret)
 		goto out_unlock;
 
+	if (ice_eswitch_vf_has_br_pvid(pf, vf)) {
+		dev_err(dev,
+			"VF %d has a bridge PVID configured, remove it before setting port VLAN\n",
+			vf_id);
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
 	vf->port_vlan_info = ICE_VLAN(local_vlan_proto, vlan_id, qos);
 	if (ice_vf_is_port_vlan_ena(vf))
 		dev_info(dev, "Setting VLAN %u, QoS %u, TPID 0x%04x on VF %d\n",
diff --git a/drivers/net/ethernet/intel/ice/ice_vf_lib.h b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
index fa436b3..3b89af9 100644
--- a/drivers/net/ethernet/intel/ice/ice_vf_lib.h
+++ b/drivers/net/ethernet/intel/ice/ice_vf_lib.h
@@ -305,6 +305,7 @@ u16 ice_get_num_vfs(struct ice_pf *pf);
 struct ice_vsi *ice_get_vf_vsi(struct ice_vf *vf);
 bool ice_is_vf_disabled(struct ice_vf *vf);
 int ice_check_vf_ready_for_cfg(struct ice_vf *vf);
+int ice_check_vf_ready_for_cfg_locked(struct ice_vf *vf);
 void ice_set_vf_state_dis(struct ice_vf *vf);
 bool ice_is_any_vf_in_unicast_promisc(struct ice_pf *pf);
 void
@@ -360,6 +361,11 @@ static inline int ice_check_vf_ready_for_cfg(struct ice_vf *vf)
 	return -EOPNOTSUPP;
 }
 
+static inline int ice_check_vf_ready_for_cfg_locked(struct ice_vf *vf)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline void ice_set_vf_state_dis(struct ice_vf *vf)
 {
 }
-- 
2.56.1

