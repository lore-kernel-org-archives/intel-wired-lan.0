Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53F3606A32D
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 16:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nENjGYQr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQMpElDC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA3DA80FA1;
	Mon,  7 Dec 2026 16:07:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uwjwk75LPwwQ; Mon,  7 Dec 2026 16:07:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E998080F86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796659627;
	b=inUA9DmS8018cbsrDPTCDubG7fdBA8FvxgX7SQWxytOu/mtZepNpH22/VUfmnRK0zkjd
	 UA3bXzLswxKSUBCk6kkEynBi7SHKxH7EE5Ic8D0LQb9l4uEb2EL3B+yZI56Wn8RazeE98
	 zkiur2QqrmPAT+70SfyFH0mtRjiP3YVG0JmfgLgpDmgch8JjHwUxqZCQUH8VVfg/6/yb4
	 oR7O0VNlcTRsxAUyFfsAftfq4aIXVbjs8fNJM8L/4L71DH2a61SFh3RImlsFAxjVPglnj
	 tTBD7nehLc+pogIAf75V4yD1EeE73G0ReGFMWMgJ/76g7CRtwyX/9Bm5H+mxhs1VLwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796659627;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nbE7pr0NC8lv613LKn/xAk4uIPub7lJJp77cSlvVSlw=;
	b=rNTdyjhBAZoYtZUeoJAmJWwScngeBddrVP3kDdfB6deztInI7Sj7EoLRLZuJs4JHGuh3
	 2fvx2t11p8Qm+DCB2F086Zce7RulReTv9C04xNmfKo4eZIQj5VCKilTXE+jVhpqarOntn
	 qBvqToFWxI7FcZbKZUSDShk7tKZTCIgheVKqC6JT3TrvL+8bkjtlfANeAEXnRVIO/FJMK
	 751f2wuufQgGW40d/FvPuNA5CT1Ztiji1CAzWeBSyhbm1MQJtLjIqU4yNYe30HWa7N2Xo
	 RmyHaIRbU76H5UnZBMsbrAWGoQgGFBC+1q86XXsd5wUEaCn+Cda1ntxlV3d01/81F8g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796659627;
	bh=nbE7pr0NC8lv613LKn/xAk4uIPub7lJJp77cSlvVSlw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nENjGYQrrVKLqOaYwT2kpckA9T0TBr8518hGVds+/GlexL9Qco391mBAcgxOt+rPF
	 bRmHluOkWPqE7S+hK5cxAVbpXYs7OehaJGZCIVNXpSeGpio/ffXlDNEH86wyf1T4wg
	 NUMPytMciLZwGr8kzearkA/y1MAeml5O3ZCYJQ1YDXhY6OuNqUMfL7HZ2KYiMvmShw
	 tBs1MY5845ExjbXrR3flVvInQkBnhxyqO9RzTuZie3vdYnGRcBPmKXTUvERIbU1FXp
	 MuZRSJqVMDuTsQ+KWP2Jx9i/kU35O9X+9Q/NZBpxf7mBUNnaFeqrcbT3dvm8tZ91+u
	 F4s4Qcx2wPLBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E998080F86;
	Mon,  7 Dec 2026 16:07:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB89A2FF
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:01:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C1A19606E0
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:01:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DrafaOB_3el7 for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 16:01:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D08D2605F1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::f29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f29; helo=mail-qv1-xf29.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RQMpElDC
Received: from mail-qv1-xf29.google.com (mail-qv1-xf29.google.com
 [IPv6:2607:f8b0:4864:20::f29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D08D2605F1
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 16:01:31 +0000 (UTC)
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-9214032a2fdso31465876d6.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 07 Dec 2026 08:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796659290; x=1797264090; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nbE7pr0NC8lv613LKn/xAk4uIPub7lJJp77cSlvVSlw=;
 b=RQMpElDCWbXrHLbxPSmLsyr/DER8Z0NF4QCZ8LOP9ny0SFR3fsozbuvoq8wN0HNbOS
 9KLBHW7GQ2xuP567GuhovmdD2tI+8IfyTcBCSKzMAYyc5CsqDMLYxbjZ+R+rSzQBSpL6
 A5faH1f4+a1o2AUWg5eSVF4M7SCd1hoC4qxW8KWrcUHd1DX+u4lF0+r62M9tC2a4caQe
 VbNkosj4rgJj0LfHfjrmGwvpNAO0Gw7GtnRRRSD49AcDW5wf5nrA//FYZaKwYPnQVGt0
 Ymb2DQubZDh2fcYx29VaIppgnYMdJpVZIcdioCb/PvnaE5dEKZE6GT7rwmmMzD2+IHq3
 6U7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796659290; x=1797264090;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=nbE7pr0NC8lv613LKn/xAk4uIPub7lJJp77cSlvVSlw=;
 b=2YqlxOv4VmwsW26HoCWYTMLO+QdmKoCnSX7G0zfgcvFguqP846I3VZm+M20WDRZb5H
 24poh+n2SKSb7PWwOtwo4IKW9DMG8cemJPDvH4Dk4nqD3gYL/weBXgq5dQIveIMH2iYF
 5nkLqVF5sNW6PIZCbRjUDB/+Bl8b3ntb05BuMuwI/nB/IKp5ExBeIuQ347PCxpYfzfkW
 RI3XfzHUWijXNg4CmKrVlvNjz2Zy5eUEewpp0t5YDODqe+NtLb9Ahu9V0K4bFHDw0l9E
 39X9ocv6oGJP2Z1oHItLxd6UdUq6RVT2ADnO0ZaLE6U1uZkCWhtAWwxId6mPQs9toq/C
 mCsw==
X-Forwarded-Encrypted: i=1;
 AL+hErEBTmZVy8pkwrq+n6b7Xw1iGgcrE1uJTuHixkVS3hYEpZliL7r7tSrvkeOm358nfy5VjAGdKsZW3lPi49bY0T4=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/ZCbBp+TYaDNVsxddeqTabSWC8K2G/g7HYvwvRN5uo+LC1cqZ6
 B2JLh5g1f8fQkCnBc/c0HbqzhZdXYbHQN+/W6VCxiSx7JfnJ1xXnFJyESuHHMWG/0ym2XHp3P0b
 hFoKakAwkCo1UwofIRLh+Uf29VG9mois=
X-Gm-Gg: AZFdTZdfMgYTooAR1oJ26Eu4PkchelTMMm2QHViiw+tUp9GEVv+18T/zieVWlUtMIuM
 CeikzF3OY8cqXsoNMSJzeUN4xOqtydvDgCkDNTVcxUze5olGKyORZWpjJm3OE3ridnv4DwwgBTX
 P26q5Q/04tBfaJks5tmHuuaU7ocP6VQqUtmaH89w2oUX609rtftSM8yHSv5byih9XR8f9RSwMRo
 lk+hDandtKd8B5sO3/V1+qWvivedgoCklsW4w3D8T+MlWokCy3pDxVqcoZVSmHayNow7i3AeaNz
 vNzoWDk3GOOtE0OsvP0Xrvr2tP0c1ZKr7NfTIPnURyfu6szJ4p15ZnvVXKLsK/YzYNag3Uufhxu
 dY6XRgYHazhMitjM2ebnmEzIINmFSgkiQgalooGo2d8Yq9EMYfpa2MS3o7+OYFII+IwrX
X-Received: by 2002:a05:622a:1aa4:b0:55d:3689:913 with SMTP id
 d75a77b69052e-55e38f91bd0mr151101331cf.77.1796659290372; Mon, 07 Dec 2026
 08:01:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179665804477.1184304.5098156870738807181@gmail.com>
 <179665817086.3307.11705886694527164035@kernel.org>
In-Reply-To: <179665817086.3307.11705886694527164035@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Tue, 8 Dec 2026 00:01:19 +0800
X-Gm-Features: Aa3M54rFL28ovAqIjcf5AcbEafyfdTOzls_dxuLgMmRymTEa70C7qYr_dquTn5c
Message-ID: <CAAi4Z-fLxKVv4Ojf4s6v4GSsT_vR+kFD1EyTXVPjr6s-FPDG1Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com
Cc: alice.michael@intel.com, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000c900ef06620d5688"
X-Mailman-Approved-At: Mon, 07 Dec 2026 16:07:04 +0000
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

--000000000000c900ef06620d5688
Content-Type: text/plain; charset="UTF-8"

Hi,

Some missing information for reviewers:

- How it was found: by our LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
ice_get_media_type() has no case for the ICE_PHY_TYPE_HIGH_200G_*
types, so they fall through to ICE_MEDIA_UNKNOWN.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. The media type chosen
for each 200G PHY type follows the matching 100G type, so please
check that it is right for E830.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
on E830 hardware.

Also adding Alice Michael, the author of the commit in the Fixes tag.

Thanks,
Alex

On Mon, Dec 07, 2026 11:42 PM, netdev-bot+sinfo@kernel.org wrote:

> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
>

--000000000000c900ef06620d5688
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div dir=3D"auto">Hi,<br><br>Some missing information=
 for reviewers:<br><br>- How it was found: by our LLM-based static analysis=
 tool that starts<br>  from existing bug fixes and looks for other code wit=
h a similar bug<br>  pattern. The report was then confirmed by manually che=
cking the code:<br>  ice_get_media_type() has no case for the ICE_PHY_TYPE_=
HIGH_200G_*<br>  types, so they fall through to ICE_MEDIA_UNKNOWN.<br><br>-=
 Whether it was triggered: no, it has not been reproduced at runtime.<br>  =
The report is based on code inspection only. The media type chosen<br>  for=
 each 200G PHY type follows the matching 100G type, so please<br>  check th=
at it is right for E830.<br><br>- Testing: compile-tested only (x86_64 allm=
odconfig). It was not tested<br>  on E830 hardware.<br><br>Also adding Alic=
e Michael, the author of the commit in the Fixes tag.<br><br>Thanks,<br>Ale=
x<br></div><br><div class=3D"gmail_extra"><div>On Mon, Dec 07, 2026 11:42 P=
M, <a href=3D"mailto:netdev-bot%2Bsinfo@kernel.org" target=3D"_blank">netde=
v-bot+sinfo@kernel.org</a> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi!<br>
<br>
This is an automated message. This series looks like a fix, but its<br>
commit messages seem to be missing some information:<br>
<br>
=C2=A0- How the issue was discovered, e.g. hit in production, hit during<br=
>
=C2=A0 =C2=A0development, syzbot report, manual code inspection, LLM or sta=
tic<br>
=C2=A0 =C2=A0analysis tool scan.<br>
<br>
=C2=A0- Whether the issue was actually triggered, or is only theoretical<br=
>
=C2=A0 =C2=A0(e.g. found by LLM and not proven at runtime). If it was trigg=
ered<br>
=C2=A0 =C2=A0please include the symptoms, like the stack trace or kernel me=
ssages.<br>
<br>
=C2=A0- What hardware the change was tested on. For driver fixes please<br>
=C2=A0 =C2=A0mention the device (and if relevant firmware version) used for=
<br>
=C2=A0 =C2=A0testing, or say that the change was not tested on real hardwar=
e.<br>
<br>
Please do not repost the series just to address the above. Instead,<br>
reply to this email with the missing information, so that reviewers<br>
can take it into account.<br>
<br>
*IMPORTANT*: If you do repost (for other reasons) - please include<br>
the relevant info in the cover letter or commit messages.<br>
-- <br>
The evaluation is done by an LLM so it may be wrong, if you think<br>
that is the case please reply and explain.<br>
</blockquote></div></div></div></div>

--000000000000c900ef06620d5688--
