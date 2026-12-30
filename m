Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8A2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=K6IWUidv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FNsGsG4f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 632DB808AD;
	Sat,  2 Jan 2027 14:11:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LC1Mx2mVnhfs; Sat,  2 Jan 2027 14:11:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EB20580838
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798899107;
	b=G9yhET8SRWrnQyCCvH9cL2KSKW8IFxNA5fnbFNOlVw83qqqknZFb/mW0vMcBXJT/gblq
	 Fa/grMbqIIl0zvdujlCv4TFC1TZ97BwaD5eBS6XRqyPTLYcrQn2r5gFWeydvYN06ZAiyV
	 EqGlt8vUvCSCfaWH6+D4qgdLm1TI5flSnr107XNj8cd0jh6aEETTdanN2yHeWHF85UC/8
	 2u/kCV1NoC8hC/i+9K2iwMr9rn34wFwXsWWR9KUR70dl+m7DWDmhv4VDyoT/gi/aNHjOB
	 l7uRwdNGbGudVxPjBx6Chxh/MnfziwZocB1fgBKb5/dU4iMnwxh2xcNaFnxFmninEQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798899107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=qUEaodrxL24NXRK55lpzrUxJw8ny5I+BaaN825goTbg=;
	b=DEFvTqylVE9FyvpS1U5YhNiQXx7XCwKeJVuxfy8WvgLm0o+Z3yxEUH2G1stbe9D7nI9L
	 GEL5lQynS+/cJtWeYKIX3IG7haeRGQqKjfVIerxUokq98FLdExyw37Bybl142r9U5tvMH
	 tL6Dfv0f8FT9oyKIVNgiH465UC90QQMFu1863RGmPks3RVLJDg1lip+d/9hEUqbi0066i
	 XA/6M2DseYZCJPfdsz9j0BSXUrMvMDKnU/IAMkP7Sg62QbpAXwYI64osCHKrh7YMmVEnU
	 kRA/TlVNzLR/gVtIhkqoL+8JePDwOyXluJ60PVYxP+7I4oYagHCq+Vv5RVW7UkO+ByQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798899107;
	bh=qUEaodrxL24NXRK55lpzrUxJw8ny5I+BaaN825goTbg=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K6IWUidvmbotNY7Idk0Bmo1g3asUjQenzORX9YGVWTARVfOV9NfFJ7JJoNTxx8QNG
	 6XOnlXBhH1Tx2MGB5qu6OwG3Ywz/DFoPRjw7Ujq2IwKZKJgCNbea5tc6w/RuI78yiM
	 1E2nXuR0Qx/KctiyUg5k34y3kvvcLEGETD/7f16GUaHl/qXozrTBcF163SzR6K1jf5
	 AdwuKOZLEVV3feVxVo9ZwTW9pFWuYb5auWVdCZw1qnkWBcT/7RtkfTIRL0KnOe4tyg
	 BB4zt/4GWPe0luYVQXwtqiDkPXw5fS8Rg+ErQo+9ZJ7y/xDA0JQl+AFYcsei7XhMSO
	 JOBHbrKOCw/lA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB20580838;
	Sat,  2 Jan 2027 14:11:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DE8DD3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0FD0340583
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Z8FbiZZBnmz for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 15:52:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 93F2B40576
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::231; helo=mail-lj1-x231.google.com;
 envelope-from=barto.gabriel@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FNsGsG4f
Received: from mail-lj1-x231.google.com (mail-lj1-x231.google.com
 [IPv6:2a00:1450:4864:20::231])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 93F2B40576
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 15:52:52 +0000 (UTC)
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-3c2b7c03566so52175731fa.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 07:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798645970; x=1799250770; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qUEaodrxL24NXRK55lpzrUxJw8ny5I+BaaN825goTbg=;
 b=FNsGsG4fNOvN6WrCgFomnS2jskSGfofLN3TOwEJh6qTxtGJYul4Xjxr+vZWtxewDa+
 U7lLwbIem/TypEcWNuJsnIoM67Ap3H+RZ0DLVqkLPlGOGhk+pjsM6BvDIsvl4io6UzwM
 FnU4LOurKQGCqdFBkzOPyHb1Rd2RIaQ4PdNzmOUMg0DKhig6AHGJL0PWufGuwORLEgdZ
 EJnGxl/JiEgZmiknfdl7UiP6J3SNrhq5FmNq8DPRskPrXnBAz+sZ5jx7M+MeuY5hfSyt
 PM+6aNdR5z+Sms/lZzmEDREr9f0dblmtMrSfqvpiozi2DwI0HNhoKO5RMEmX0EZvTe3l
 esMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798645970; x=1799250770;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=qUEaodrxL24NXRK55lpzrUxJw8ny5I+BaaN825goTbg=;
 b=g2vQWlkfDxUgSI8jNWGTKFShJAB1Bdoa5RkjU5yLV0FMhqUocbBpGevJwB3HB2VBNr
 J/Obyl0k/jVHWcrrs93cUrnn012V4A4MnoiEtA4zrm+3fRsQuvFawyMQJCErEU9GC805
 LVPpKMwtwK4GXLLLXA6mCgYh4LotBuroCpFXCBwYnjwfZM5zjFnTSx0vVFhFy7EsAR4M
 zUZHeNChO2VpbGjXH/7YF9jAEfXH1YI8Vh+FP+MMZaQI6e3YqGD76nFFkfd7BQlpYXQ0
 f9pQ8Ec636JlPYa5jZxfjilw51rhWxuuY3Ryh5Nwb2ROQQQ8XlQNk2P4uts/zo5FRXnm
 hPHg==
X-Gm-Message-State: AB4q+uGf0pSyUbX2jX+zn/J9i0+0ptl+UhCGolzr5aryLM119FrkCbY9
 ZSqNaoPpVRmIDY4cVbpoT+0fiLKhj0yKmUfqZVopzkk6Yihtu44kd8VNM/6v8b4jKH45Wlkfk4F
 diR/noTyzMdaLMzEoe3SOFHrjMoRgwV3Utw==
X-Gm-Gg: AZFdTZfUSqVsHNmV7yqA3gLc0plyfi/8NsJ9ejU5Lb3wCrjbd7td8cKFdX0rtNkECLk
 wChLZbTcrfSeSvfezg+8iv5NlID8QHFYse3SnrmsTnnhjAfPkYqkQ4VG2o9e3XC/XpHHeTzRe3u
 06ky64bW6G5UOP8gt7mHrcXqF8D211YG2whXj38dQMbFvHrdc4keA+z4Ybf6I2ImBblzNFwH/5h
 R8x/qhRxSmWlnZGlBuyiwHrbaCc3VNq8OFfFs91xTZUcmbLMxAZNTWm7VdVoKMYYCP2AcB4vsaR
 P+61cVdNnS3I+ykAwWUzAB/5C3+WSgHECREGwxjCQ/8/5L6nEG3De0seoXDQC9YpU3PFCKVAk2S
 fJG2d/2IYp6ebnVmUQc/ld1rYn/Jwo62+bD/Dfj9Usj5w+sWdG+mdKyJUNTjbk9GFqAawI9vkZ3
 7GvpbLX3vziF7j3xNDOt19/N/g4qWuU8hk2u4lPCc02KGki9Nv6/IVxwDCMLeOUKNMinvWkA==
X-Received: by 2002:a05:651c:a1b0:b0:3b0:4264:9886 with SMTP id
 38308e7fff4ca-3c25367f6e6mr58411881fa.6.1798645969606; Wed, 30 Dec 2026
 07:52:49 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 07:52:48 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gabriel Bartolazzi <barto.gabriel@gmail.com>
Date: Wed, 30 Dec 2026 07:52:48 -0800
X-Gm-Features: Aa3M54q52mGEisueGakPY3yqBhXFnmARsO8NNbPNrkBi3DWdlZNWUSESOEf-T7s
Message-ID: <CAHq_mU72GxWSV2Ms7kdKZtjGzxq+1Z-Qvzzts9sKmyBr+nG5PA@mail.gmail.com>
Subject: [BUG] e1000e: I219-LM (8086:15bd) stuck in DMoff after cable replug:
 10 Mbps link, repeated Tx hangs
To: intel-wired-lan@lists.osuosl.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 jacob.e.keller@intel.com, vitaly.lifshits@intel.com, 
 alexander.usyskin@intel.com, netdev@vger.kernel.org
Content-Type: multipart/alternative; boundary="000000000000185f460663dbe61b"
X-Mailman-Approved-At: Sat, 02 Jan 2027 14:11:45 +0000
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
X-Spam-Status: No, score=-0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000185f460663dbe61b
Content-Type: text/plain; charset="UTF-8"

Hi,

On an HP EliteBook 840 G6, replugging the Ethernet cable after it has been
unplugged for more than ~20 minutes sometimes leaves the MAC in DMoff. The
driver then reports link up at 10 Mbps on a gigabit link and every transmit
hangs. The watchdog resets the adapter about every 12 s, usually without
recovering it.

Waking the ME (power/control=on for mei_me) makes the MAC leave DMoff and
the
link comes back at 1000 Mbps within seconds.

This looks like the case that def4ec6dce39 ("e1000e: PCIm function state
support") was meant to handle, but the wait for DMoff exit times out.

Hardware / software
NIC: Intel I219-LM (6) [8086:15bd] rev 11, subsystem 103c:8549
BIOS: R70 Ver. 01.33.00 (07/03/2025), ME firmware 12.0.97.2608
Kernel: 7.3.11-300.fc45.x86_64, not tainted
ich8lan.c is identical in current mainline (7.4), and the
watchdog code in netdev.c is unchanged.

Log
11:40:46 NIC Link is Down
12:05:44 NIC Link is Up 10 Mbps Full Duplex, Flow Control: Rx/Tx
12:06:00 Detected Hardware Unit Hang:
MAC Status <40080003>
PHY Status <796d>
PHY 1000BASE-T Status <3c00>
PHY Extended Status <3000>
PCI Status <10>
12:06:05 NETDEV WATCHDOG: transmit queue 0 timed out 5001 ms
12:06:05 Reset adapter unexpectedly
12:06:11 NIC Link is Up 10 Mbps Full Duplex, Flow Control: Rx/Tx
(repeats, 160 resets in the first 31 minutes)

Analysis
- MAC Status 0x40080003 has E1000_STATUS_PCIM_STATE (bit 30) set and speed
bits 00 (10 Mbps). The PHY reports a good 1000BASE-T link: local and
remote receiver OK, partner 1000FD. MAC and PHY disagree.
- In e1000_watchdog_task(), when PCIM_STATE does not clear within
dmoff_exit_timeout, the driver only does e_dbg("Error in exiting dmoff")
and continues. e1000_phy_hw_reset() runs only if the bit clears. The
link is then announced with the speed read from STATUS.
- e1000_reset_task() goes through e1000e_reinit_locked(), which does not
call e1000_init_phy_workarounds_pchlan(); probe and resume do.
- mei_me is runtime suspended 99.98% of the time on this system.
def4ec6dce39 names MEI runtime PM (5d8682588605) as the trigger.

History on this machine (journal, 500 boots since 2026-03-02)
- 5 failures with this signature, all with MAC Status 0x40080003:
2026-04-27 6.19.13 unplugged 7405 s
2026-05-06 6.19.14 unplugged 2207 s
2026-05-13 7.0.4 unplugged 2387 s
2026-10-26 7.2.11 unplugged 1437 s
2026-12-30 7.3.11 unplugged 1498 s
- Replugs with no suspend in between: 5 of 13 failed after >= 20 min
unplugged, 0 of 15 after 5 s to 20 min.
- Recovery varied:
2026-04-27 replug came back at 10 Mbps; reboot fixed it
2026-05-06 replug came back at 1000 Mbps
2026-05-13 replug came back at 10 Mbps, next adapter reset fixed it
2026-10-26 replug came back at 10 Mbps, 494 resets in 95 min did not
help; reboot fixed it
2026-12-30 still failing after 160 resets
- Seen with two different link partners (1000BASE-T Status 3c00 / 3800).
- On 2026-05-13 bit 30 cleared between two hang dumps 2 s apart
(0x40080003 -> 0x00080083) and the MAC speed changed to 1000 with it.

Live test
Done while the NIC was failing, with e1000e dynamic debug enabled. Cable and
driver were not touched in steps A and B.

A. mei_me power/control=auto, runtime suspended, 30 s:
STATUS 0x40080003 with link, 0x40080000 without; 10 Mbps
"Error in exiting dmoff" on each of the 3 link-up attempts
"PCI-E Master disable polling has failed." on each of the 3 resets
B. echo on > /sys/bus/pci/devices/0000:00:16.0/power/control
next sample, 3 s later: STATUS 0x00080083, 1000 Mbps
stable for the remaining 36 s, no further resets
C. power/control back to auto, e1000e reloaded: still 1000 Mbps. This does
not show whether a reload alone would recover, as B already had.

Questions
- Is the ME expected to need waking by the host for the MAC to leave DMoff,
or is this an ME firmware problem?
- When DMoff exit times out, should e1000e still report link up? Logging the
timeout at warning level would also make this much easier to diagnose.

The full debug log is available on request. I can test patches on this
machine.

--000000000000185f460663dbe61b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>On an HP EliteBook 840 G6, replugg=
ing the Ethernet cable after it has been<br>unplugged for more than ~20 min=
utes sometimes leaves the MAC in DMoff. The<br>driver then reports link up =
at 10 Mbps on a gigabit link and every transmit<br>hangs. The watchdog rese=
ts the adapter about every 12 s, usually without<br>recovering it.<br><br>W=
aking the ME (power/control=3Don for mei_me) makes the MAC leave DMoff and =
the<br>link comes back at 1000 Mbps within seconds.<br><br>This looks like =
the case that def4ec6dce39 (&quot;e1000e: PCIm function state<br>support&qu=
ot;) was meant to handle, but the wait for DMoff exit times out.<br><br>Har=
dware / software<br>  NIC:     Intel I219-LM (6) [8086:15bd] rev 11, subsys=
tem 103c:8549<br>  BIOS:    R70 Ver. 01.33.00 (07/03/2025), ME firmware 12.=
0.97.2608<br>  Kernel:  7.3.11-300.fc45.x86_64, not tainted<br>           i=
ch8lan.c is identical in current mainline (7.4), and the<br>           watc=
hdog code in netdev.c is unchanged.<br><br>Log<br>  11:40:46 NIC Link is Do=
wn<br>  12:05:44 NIC Link is Up 10 Mbps Full Duplex, Flow Control: Rx/Tx<br=
>  12:06:00 Detected Hardware Unit Hang:<br>             MAC Status        =
     &lt;40080003&gt;<br>             PHY Status             &lt;796d&gt;<b=
r>             PHY 1000BASE-T Status  &lt;3c00&gt;<br>             PHY Exte=
nded Status    &lt;3000&gt;<br>             PCI Status             &lt;10&g=
t;<br>  12:06:05 NETDEV WATCHDOG: transmit queue 0 timed out 5001 ms<br>  1=
2:06:05 Reset adapter unexpectedly<br>  12:06:11 NIC Link is Up 10 Mbps Ful=
l Duplex, Flow Control: Rx/Tx<br>  (repeats, 160 resets in the first 31 min=
utes)<br><br>Analysis<br>  - MAC Status 0x40080003 has E1000_STATUS_PCIM_ST=
ATE (bit 30) set and speed<br>    bits 00 (10 Mbps). The PHY reports a good=
 1000BASE-T link: local and<br>    remote receiver OK, partner 1000FD. MAC =
and PHY disagree.<br>  - In e1000_watchdog_task(), when PCIM_STATE does not=
 clear within<br>    dmoff_exit_timeout, the driver only does e_dbg(&quot;E=
rror in exiting dmoff&quot;)<br>    and continues. e1000_phy_hw_reset() run=
s only if the bit clears. The<br>    link is then announced with the speed =
read from STATUS.<br>  - e1000_reset_task() goes through e1000e_reinit_lock=
ed(), which does not<br>    call e1000_init_phy_workarounds_pchlan(); probe=
 and resume do.<br>  - mei_me is runtime suspended 99.98% of the time on th=
is system.<br>    def4ec6dce39 names MEI runtime PM (5d8682588605) as the t=
rigger.<br><br>History on this machine (journal, 500 boots since 2026-03-02=
)<br>  - 5 failures with this signature, all with MAC Status 0x40080003:<br=
>      2026-04-27  6.19.13  unplugged 7405 s<br>      2026-05-06  6.19.14  =
unplugged 2207 s<br>      2026-05-13  7.0.4    unplugged 2387 s<br>      20=
26-10-26  7.2.11   unplugged 1437 s<br>      2026-12-30  7.3.11   unplugged=
 1498 s<br>  - Replugs with no suspend in between: 5 of 13 failed after &gt=
;=3D 20 min<br>    unplugged, 0 of 15 after 5 s to 20 min.<br>  - Recovery =
varied:<br>      2026-04-27  replug came back at 10 Mbps; reboot fixed it<b=
r>      2026-05-06  replug came back at 1000 Mbps<br>      2026-05-13  repl=
ug came back at 10 Mbps, next adapter reset fixed it<br>      2026-10-26  r=
eplug came back at 10 Mbps, 494 resets in 95 min did not<br>               =
   help; reboot fixed it<br>      2026-12-30  still failing after 160 reset=
s<br>  - Seen with two different link partners (1000BASE-T Status 3c00 / 38=
00).<br>  - On 2026-05-13 bit 30 cleared between two hang dumps 2 s apart<b=
r>    (0x40080003 -&gt; 0x00080083) and the MAC speed changed to 1000 with =
it.<br><br>Live test<br>  Done while the NIC was failing, with e1000e dynam=
ic debug enabled. Cable and<br>  driver were not touched in steps A and B.<=
br><br>  A. mei_me power/control=3Dauto, runtime suspended, 30 s:<br>      =
 STATUS 0x40080003 with link, 0x40080000 without; 10 Mbps<br>       &quot;E=
rror in exiting dmoff&quot; on each of the 3 link-up attempts<br>       &qu=
ot;PCI-E Master disable polling has failed.&quot; on each of the 3 resets<b=
r>  B. echo on &gt; /sys/bus/pci/devices/0000:00:16.0/power/control<br>    =
   next sample, 3 s later: STATUS 0x00080083, 1000 Mbps<br>       stable fo=
r the remaining 36 s, no further resets<br>  C. power/control back to auto,=
 e1000e reloaded: still 1000 Mbps. This does<br>     not show whether a rel=
oad alone would recover, as B already had.<br><br>Questions<br>  - Is the M=
E expected to need waking by the host for the MAC to leave DMoff,<br>    or=
 is this an ME firmware problem?<br>  - When DMoff exit times out, should e=
1000e still report link up? Logging the<br>    timeout at warning level wou=
ld also make this much easier to diagnose.<br><br>The full debug log is ava=
ilable on request. I can test patches on this machine.</div></body></html>

--000000000000185f460663dbe61b--
